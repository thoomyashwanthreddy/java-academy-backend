"""Bounded release gate, ONLY for disposable local/CI deployment. No external provider calls."""
import json, os, urllib.request, urllib.error, time, statistics, concurrent.futures
from urllib.parse import urlsplit
BASE=os.getenv('ACADEMY_API_BASE','http://127.0.0.1:8080/api/v1').rstrip('/')
u=urlsplit(BASE)
assert u.scheme=='http' and u.hostname in ('localhost','127.0.0.1','::1') and u.path=='/api/v1' and not u.username and not u.query and not u.fragment, 'Only localhost disposable test deployment accepted'
assert os.getenv('MOCK_PROVIDERS')=='1','MOCK_PROVIDERS=1 required'
class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self,*args,**kwargs): return None
opener=urllib.request.build_opener(urllib.request.ProxyHandler({}),NoRedirect())
def request(path,method='GET',body=None,headers=None):
    h=dict(headers or {})
    if body is not None:h['Content-Type']='application/json'
    req=urllib.request.Request(BASE+path,method=method,headers=h,data=None if body is None else json.dumps(body).encode())
    when=time.perf_counter()
    try:
        with opener.open(req,timeout=12) as r:return r.status,r.headers,r.read(),(time.perf_counter()-when)*1000
    except urllib.error.HTTPError as e:return e.code,e.headers,e.read(),(time.perf_counter()-when)*1000
def expect(path,method='GET',body=None,headers=None,status=401):
    code,head,raw,_=request(path,method,body,headers)
    assert code==status,(path,code,status)
    return head,raw
# Never log access tokens, user data, API keys or hidden tests.
for path,method,body in [
 ('/auth/v6/identities','GET',None),('/auth/v6/oauth/github/link','POST',None),
 ('/studio/tutor','POST',{'question':'test','mode':'TEACHER'}),('/studio/usage','GET',None),
 ('/academy/v6/state','GET',None),('/studio/run','POST',{'source':'class Main{}','stdin':''}),
 ('/editorial/queue','GET',None),('/account','GET',None)]:
    expect(path,method,body)
expect('/auth/me',headers={'Authorization':'Bearer invalid'})
# Deny unauthorized origin, allow configured one. Browser bearer token is not sent in cookies.
h,_=expect('/auth/v6/providers','OPTIONS',headers={'Origin':'https://not-allowed.invalid','Access-Control-Request-Method':'GET'},status=403)
assert not h.get('Access-Control-Allow-Origin')
h,_=expect('/auth/v6/providers','OPTIONS',headers={'Origin':'http://localhost:3000','Access-Control-Request-Method':'GET'},status=200)
assert h.get('Access-Control-Allow-Origin')=='http://localhost:3000'
# Invalid state must not yield an exchange ticket, even without configured real credentials.
h,_=expect('/auth/v6/oauth/github/callback?state=invalid&code=invalid',status=303)
assert '#oauth-failed/' in h.get('Location','') and '#oauth-complete/' not in h.get('Location','')
assert 'no-store' in h.get('Cache-Control','')
# Only CI's explicit dummy client may initiate a redirect; never follow it to GitHub.
if os.getenv('V71_TEST_LINK')=='1':
    _,raw=expect('/auth/login','POST',{'email':'v6-ci-one@example.test','password':'LocalTestPass123!'},status=200)
    auth={'Authorization':'Bearer '+json.loads(raw)['token']}
    _,raw=expect('/auth/v6/identities',headers=auth,status=200)
    assert 'linked' in json.loads(raw)
    _,raw=expect('/auth/v6/oauth/github/link','POST',headers=auth,status=200)
    ticket=json.loads(raw)['ticket']
    h,_=expect('/auth/v6/oauth/github/start?link='+ticket,status=303)
    assert h.get('Location','').startswith('https://github.com/login/oauth/authorize?')
    assert 'HttpOnly' in h.get('Set-Cookie','') and 'SameSite=Lax' in h.get('Set-Cookie','')
    expect('/auth/v6/oauth/github/start?link='+ticket,status=400)
    print('PASS authenticated account-link initiation and one-use ticket replay rejection.')
# Public serialized catalog should not expose private grading fields.
_,raw=expect('/public/learning-content',status=200)
data=json.loads(raw)
def validate(x):
    if isinstance(x,dict):
        for k,v in x.items():
            assert k.lower() not in {'hidden_tests','hiddentests','harness','testcases','password','apikey','token_hash','secret'},k
            validate(v)
    elif isinstance(x,list):
        for v in x:validate(v)
validate(data)
assert len(data['NEW_CHALLENGES'])==36
print('PASS: anonymous access control, invalid bearer, CORS, OAuth callback failure, public catalog inspection.')
# Bounded read-only load; no runner, editorial mutation, OAuth or AI provider calls.
paths=['/public/catalog','/public/practice-bank?size=10','/public/runtimes','/lessons/collections?edition=21']
concurrency=8; count=120
def probe(i):
    code,_,_,ms=request(paths[i%len(paths)])
    return code,ms
start=time.perf_counter()
with concurrent.futures.ThreadPoolExecutor(max_workers=concurrency) as executor: results=list(executor.map(probe,range(count)))
duration=time.perf_counter()-start
latencies=sorted(ms for _,ms in results); p95=latencies[int(.95*len(latencies))-1]
failures=sum(code!=200 for code,_ in results)
print(f'Backend sampled read load: requests={count} workers={concurrency} failures={failures} p50={statistics.median(latencies):.1f}ms p95={p95:.1f}ms rate={count/duration:.1f} req/s')
assert not failures and p95<3000,'Read-load gate failed: investigate logs/DB and rerun on comparable environment'
