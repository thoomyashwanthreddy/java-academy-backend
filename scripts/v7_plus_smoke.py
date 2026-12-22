"""Real API / PostgreSQL verification on disposable GitHub CI only."""
import json,os,urllib.request as u,urllib.error,subprocess
assert os.getenv('MOCK_PROVIDERS')=='1' and os.getenv('PGDATABASE')=='academy'
base='http://localhost:8080/api/v1'
def call(path,method='GET',body=None,token=None,code=200):
    headers={'Content-Type':'application/json'}
    if token:headers['Authorization']='Bearer '+token
    req=u.Request(base+path,data=json.dumps(body).encode() if body is not None else None,headers=headers,method=method)
    try:
        with u.urlopen(req,timeout=115) as r:s=r.status;raw=r.read()
    except urllib.error.HTTPError as e:s=e.code;raw=e.read()
    assert s==code,(path,s,code,raw[:300])
    return json.loads(raw) if raw else None
def login(email):return call('/auth/login','POST',{'email':email,'password':'LocalTestPass123!'})['token']
owner=login('v6-ci-one@example.test');other=login('v6-ci-two@example.test')
call('/feedback',code=401)
f=call('/feedback','POST',{'category':'CONTENT','context':'CI original test','rating':4,'detail':'A useful example should show transaction failure.'},other)
fid=f['id']
assert any(x['id']==fid for x in call('/feedback',token=other))
assert all(x['id']!=fid for x in call('/feedback',token=owner))
call('/feedback/'+fid,'DELETE',token=owner,code=404)
call('/editorial/feedback',token=other,code=403)
row=next(x for x in call('/editorial/feedback',token=owner) if x['id']==fid)
call('/editorial/feedback/'+fid,'PUT',{'revision':row['revision'],'status':'PLANNED','reply':'We will review the transaction example.'},owner)
call('/editorial/feedback/'+fid,'PUT',{'revision':row['revision'],'status':'RESOLVED','reply':'Stale revision'},owner,409)
assert next(x for x in call('/feedback',token=other) if x['id']==fid)['status']=='PLANNED'
call('/feedback/'+fid,'DELETE',token=other)
assert all(x['id']!=fid for x in call('/editorial/feedback',token=owner))
call('/capstones/progress',code=401)
call('/capstones/inventory-api/run','PUT',{'completed':True},other)
assert {'project':'inventory-api','checkpoint':'run'}.items() <= next(x for x in call('/capstones/progress',token=other) if x['project']=='inventory-api').items()
assert not any(x['project']=='inventory-api' for x in call('/capstones/progress',token=owner))
call('/capstones/inventory-api/run','PUT',{'completed':False},other)
call('/capstones/inventory-api/fake','PUT',{'completed':True},other,404)
call('/editorial/curriculum',token=other,code=403)
subprocess.check_call(['psql','-v','ON_ERROR_STOP=1','-c',"""INSERT INTO discovery_feed(source,external_id,title,url,published_at,release_notes) VALUES ('apache/maven','987654323','V7.0.1 curriculum CI fixture','https://github.com/apache/maven/releases/tag/v-plus-ci-fixture',now(),'Private source notes') ON CONFLICT DO NOTHING"""])
call('/editorial/curriculum/collect','POST',{},owner)
row=next(x for x in call('/editorial/curriculum',token=owner) if x['sourceTitle']=='V7.0.1 curriculum CI fixture')
id=row['id'];slug=row['slug']
assert all(x['id']!=id for x in call('/public/lesson-updates/'+slug))
body='Original test-only explanation: compare the Maven plugin and compiler version, reproduce the build in a clean environment, then document the compatibility checks.'
call('/editorial/curriculum/'+str(id),'PUT',{'revision':row['revision'],'decision':'PUBLISH','body':body},other,403)
saved=call('/editorial/curriculum/'+str(id),'PUT',{'revision':row['revision'],'decision':'SAVE','body':body},owner)
assert all(x['id']!=id for x in call('/public/lesson-updates/'+slug))
pub=call('/editorial/curriculum/'+str(id),'PUT',{'revision':saved['revision'],'decision':'PUBLISH','body':body},owner)
published=next(x for x in call('/public/lesson-updates/'+slug) if x['id']==id)
assert published['body']==body and 'evidence' not in published
call('/editorial/curriculum/'+str(id),'PUT',{'revision':saved['revision'],'decision':'CORRECT','body':body},owner,409)
corr=call('/editorial/curriculum/'+str(id),'PUT',{'revision':pub['revision'],'decision':'CORRECT','body':body+' Confirmed only in our fixture.'},owner)
call('/editorial/curriculum/'+str(id)+'/history',token=other,code=403)
assert len(call('/editorial/curriculum/'+str(id)+'/history',token=owner))==3
call('/editorial/curriculum/'+str(id),'PUT',{'revision':corr['revision'],'decision':'RETRACT','body':''},owner)
assert all(x['id']!=id for x in call('/public/lesson-updates/'+slug))
p=call('/practice/v7x-balance-ledger',token=owner)
assert len(p['tests'])==2 and 'harness' not in p and 'solution' not in p
assert p['inputFormat'] if 'inputFormat' in p else p['input_format']
print('PASS V7.0.1 real API: privacy, progress, review transitions, stale revision, hidden tests')
