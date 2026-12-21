"""Disposable CI database only. Never execute against Neon or production."""
import json,os,subprocess,urllib.request,urllib.error
assert os.getenv('MOCK_PROVIDERS')=='1'
BASE='http://localhost:8080/api/v1'
def call(path,method='GET',body=None,token=None,code=200):
    h={'Content-Type':'application/json'}
    if token:h['Authorization']='Bearer '+token
    request=urllib.request.Request(BASE+path,data=json.dumps(body).encode() if body is not None else None,headers=h,method=method)
    try:
        with urllib.request.urlopen(request,timeout=30) as response: status=response.status; raw=response.read()
    except urllib.error.HTTPError as err: status=err.code;raw=err.read()
    assert status==code,(path,status,code,raw[:300])
    return json.loads(raw) if raw else None
def sql(s):subprocess.check_call(['psql','-v','ON_ERROR_STOP=1','-c',s])
def login(email):return call('/auth/login','POST',{'email':email,'password':'LocalTestPass123!'})['token']
owner=login('v6-ci-one@example.test');other=login('v6-ci-two@example.test')
call('/editorial/queue',code=401);call('/editorial/queue',token=other,code=403)
call('/internal/editorial/refresh','POST',{},code=403)
sql("""INSERT INTO discovery_feed(source,external_id,title,url,published_at) VALUES ('spring-projects/spring-boot','987654321','Review fixture','https://github.com/spring-projects/spring-boot/releases/tag/v-ci-fixture',now()) ON CONFLICT DO NOTHING""")
call('/editorial/import','POST',{},owner)
assert call('/editorial/import','POST',{},owner)['created']==0
draft=next(a for a in call('/editorial/queue',token=owner) if a['title']=='Review fixture')
id=draft['id']; assert all(a['id']!=id for a in call('/public/journal'))
decision={'revision':draft['revision'],'action':'PUBLISH','title':'Reviewed fixture','body':'REVIEW REQUIRED'}
call(f'/editorial/{id}/review','POST',decision,owner,400)
decision['body']='This is an original disposable test article. Review the upstream release notes and compatibility matrix before upgrading an application.'
call(f'/editorial/{id}/review','POST',decision,other,403)
result=call(f'/editorial/{id}/review','POST',decision,owner)
assert any(a['id']==id for a in call('/public/journal'))
call(f'/editorial/{id}/review','POST',decision,owner,409)
call(f'/editorial/{id}/review','POST',{'revision':result['revision'],'action':'RETRACT'},owner)
assert all(a['id']!=id for a in call('/public/journal'))
assert any('immutable' in str(q).lower() for q in call('/public/knowledge-check/collections'))
print('PASS reviewer authorization, no draft disclosure, deduplication, placeholder rejection, publication, stale revision and retraction')
