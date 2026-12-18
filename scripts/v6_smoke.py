"""Live API smoke against disposable local/CI database seeded by v6_ci_seed.sql."""
import os,json,urllib.request,urllib.error
BASE=os.getenv('ACADEMY_API_BASE','http://localhost:8080/api/v1')
def call(path,method='GET',body=None,token=None,expect=200):
    h={}
    if token:h['Authorization']='Bearer '+token
    b=None
    if body is not None:h['Content-Type']='application/json';b=json.dumps(body).encode()
    r=urllib.request.Request(BASE+path,data=b,headers=h,method=method)
    try:
        with urllib.request.urlopen(r,timeout=20) as res:status=res.status;out=res.read()
    except urllib.error.HTTPError as e:status=e.code;out=e.read()
    assert status==expect,(path,status,expect,out[:300])
    return json.loads(out) if out else None
assert call('/lessons/java-basics?edition=21')['slug']=='java-basics'
call('/lessons/collections?edition=21',expect=401)
call('/academy/v6/content',expect=401)
call('/auth/login','POST',{'email':'v6-ci-unverified@example.test','password':'LocalTestPass123!'},expect=403)
def login(n):return call('/auth/login','POST',{'email':f'v6-ci-{n}@example.test','password':'LocalTestPass123!'})['token']
one,two=login('one'),login('two')
catalog=call('/academy/v6/content',token=one)
assert len(catalog['CATALOG'])==198 and len(catalog['BANK'])==1017
assert sum(len(r[2]) for r in catalog['DSA_UNITS'])==84
call('/academy/v6/state/v54-goal','PUT','senior',one)
assert call('/academy/v6/state',token=one)['v54-goal']=='senior'
assert call('/academy/v6/state',token=two).get('v54-goal')!='senior'
call('/academy/v6/lesson/complete','PUT',{'slug':'collections'},one)
assert 'collections' in call('/academy/v6/state',token=one)['completed']
assert 'collections' not in call('/academy/v6/state',token=two)['completed']
call('/academy/v6/lesson/bookmark','PUT',{'slug':'collections','bookmarked':True},one)
assert any(x.endswith('/collections') for x in call('/academy/v6/state',token=one)['v54-bookmarks'])
assert call('/practice/v6-rolling',token=one)['id']=='v6-rolling'
call('/auth/logout','POST',token=one)
call('/academy/v6/state',token=one,expect=401)
print('PASS: guest access, verified login, protected content, ownership, existing lesson progress, bookmark, new challenge and revocation.')
