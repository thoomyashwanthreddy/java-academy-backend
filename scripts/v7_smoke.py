"""Disposable PostgreSQL CI + mocked providers only. Never run against production."""
import json,os,subprocess,urllib.request,urllib.error
assert os.getenv('MOCK_PROVIDERS')=='1'
BASE='http://localhost:8080/api/v1'
def call(path,method='GET',body=None,token=None,code=200):
    headers={'Content-Type':'application/json'}
    if token: headers['Authorization']='Bearer '+token
    req=urllib.request.Request(BASE+path,data=json.dumps(body).encode() if body is not None else None,headers=headers,method=method)
    try:
        with urllib.request.urlopen(req,timeout=30) as res: status=res.status; raw=res.read()
    except urllib.error.HTTPError as e: status=e.code; raw=e.read()
    assert status==code,(path,status,code,raw[:400])
    return json.loads(raw) if raw else None
def sql(s):subprocess.check_call(['psql','-v','ON_ERROR_STOP=1','-c',s])
def login(email):return call('/auth/login','POST',{'email':email,'password':'LocalTestPass123!'})['token']
owner=login('v6-ci-one@example.test');other=login('v6-ci-two@example.test')
call('/learning/insights',code=401)
evidence=call('/learning/insights',token=owner)
assert len(evidence['topics'])>=190 and evidence['coding']['attempted']>=0
assert next(t for t in evidence['topics'] if t['slug']=='mockito-doubles')['latestScore'] is not None
call('/practice/v7-idempotent-total',token=owner)
p=call('/practice/v7-idempotent-total',token=owner)
assert len(p['tests'])==2 and 'harness' not in p and 'solution' not in p
call('/editorial/health',token=other,code=403)
health=call('/editorial/health',token=owner);assert 'status' in health and health['aiDraftEnabled'] is False
sql("""INSERT INTO discovery_feed(source,external_id,title,url,published_at,release_notes) VALUES ('apache/maven','987654322','V7 review fixture','https://github.com/apache/maven/releases/tag/v-ci-fixture',now(),'Private upstream test evidence') ON CONFLICT DO NOTHING""")
call('/editorial/import','POST',{},owner)
draft=next(a for a in call('/editorial/queue',token=owner) if a['title']=='V7 review fixture')
assert draft['releaseNotes']=='Private upstream test evidence'
id=draft['id'];call(f'/editorial/{id}/suggest','POST',{},owner,503)
body='This is an original disposable test article about checking Maven compatibility, running the build tests and documenting migration effects.'
saved=call(f'/editorial/{id}/review','POST',{'revision':draft['revision'],'action':'SAVE_DRAFT','title':'V7 draft','body':body},owner)
assert saved['status']=='DRAFT'
assert all(a['id']!=id for a in call('/public/journal'))
pub=call(f'/editorial/{id}/review','POST',{'revision':saved['revision'],'action':'PUBLISH','title':'V7 article','body':body},owner)
before=next(a for a in call('/public/journal') if a['id']==id)
assert 'releaseNotes' not in before
corr=call(f'/editorial/{id}/review','POST',{'revision':pub['revision'],'action':'CORRECT','title':'V7 corrected','body':body+' Correction: confirm plugin support.'},owner)
after=next(a for a in call('/public/journal') if a['id']==id)
assert before['publishedAt']==after['publishedAt'] and after['title']=='V7 corrected'
assert len(call(f'/editorial/{id}/history',token=owner))>=3
call(f'/editorial/{id}/history',token=other,code=403)
post=call('/feed','POST',{'title':'V7 moderation fixture','body':'Community moderation fixture only','category':'IDEA'},other)
pid=post['id'];call('/editorial/community',token=other,code=403)
assert any(str(p['id'])==pid for p in call('/editorial/community',token=owner))
assert all(str(p['id'])!=pid for p in call('/public/community'))
call('/editorial/community/'+pid,'POST',{'expected':'PENDING','decision':'VISIBLE'},owner)
assert any(str(p['id'])==pid for p in call('/public/community'))
call('/editorial/community/'+pid,'POST',{'expected':'PENDING','decision':'REJECTED'},owner,409)
call('/editorial/community/'+pid,'POST',{'expected':'VISIBLE','decision':'REJECTED'},owner)
assert all(str(p['id'])!=pid for p in call('/public/community'))
print('PASS V7 evidence, runner metadata, private review evidence, draft/correction history, owner moderation, stale transition guards')
