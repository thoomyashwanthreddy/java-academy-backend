#!/usr/bin/env python3
"""Run against disposable local PostgreSQL with optional providers disabled."""
import json, urllib.request, urllib.error, uuid, os
base=os.getenv('ACADEMY_API','http://127.0.0.1:8080/api/v1'); count=0
def call(path, method='GET', body=None, token=None, expected=200):
 global count
 h={'Content-Type':'application/json'}
 if token: h['Authorization']='Bearer '+token
 try:
  with urllib.request.urlopen(urllib.request.Request(base+path,method=method,headers=h,data=json.dumps(body).encode() if body is not None else None),timeout=30) as r: status=r.status; raw=r.read()
 except urllib.error.HTTPError as e: status=e.code;raw=e.read()
 assert status==expected,(method,path,status,raw[:1000]);count+=1; print('PASS',method,path,status,flush=True);return json.loads(raw) if raw else None
def register():return call('/auth/register','POST',{'email':f'v4-{uuid.uuid4()}@example.test','displayName':'V4 Tester','password':'smoke-password-123','level':'BEGINNER'})['token']
c=call('/public/catalog'); assert len(c['modules'])==13 and {e['version']:e['lessonCount'] for e in c['editions']}=={8:178,11:182,17:184,21:187,25:189,27:198}; assert sum(x['total'] for x in c['practice'] if x['version']==27)==1017
for v in (8,11,17,21,25):
 assert len(call(f'/public/catalog/{v}'))==13; assert call(f'/public/practice?version={v}'); assert call(f'/public/search?version={v}&q=java')['lessons']
assert len(call('/modules'))==13;call('/practice',expected=401);assert len(call('/learning/evolution/java-basics'))==6
t=register();o=register();assert len(call('/learning/evolution/java-basics',token=t))==6
for v in (8,11,17,21,25):assert len(call(f'/modules?edition={v}',token=t))==13
p=call('/practice?version=21',token=t)[0];id=p['id'];d=call('/practice/'+id,token=t);assert 'solution' not in d and 'harness' not in d and 'hints' not in d and d['tests'];assert len(call('/practice/'+id+'/hints?count=1',token=t))==1;assert len(call('/practice/'+id+'/hints?count=3',token=t))==3;assert call('/practice/'+id+'/solution',token=t)['solution'];assert call('/practice/daily?version=21',token=t)['id'];
if not d['executionEnabled']:call('/practice/'+id+'/grade','POST',{'source':d['starter'],'stdin':''},token=t,expected=503)
n=call('/notebook','POST',{'title':'First note','body':'private'},token=t)['id'];assert call('/notebook',token=t)['notes'][0]['id']==n;assert not call('/notebook',token=o)['notes'];call('/notebook/'+n,'PUT',{'title':'Steal','body':'x'},token=o,expected=404);call('/notebook/'+n,'PUT',{'title':'Updated','body':'x'},token=t);assert call('/notebook',token=t)['notes'][0]['title']=='Updated';call('/notebook/'+n,'DELETE',token=t)
f=call('/feed','POST',{'title':'A draft','body':'Private pending content','category':'IDEA'},token=t);assert f['status']=='PENDING';assert all(p['id']!=f['id'] for p in call('/public/community'));assert call('/feed/mine',token=t)[0]['id']==f['id'];call('/feed/'+f['id'],'DELETE',token=o,expected=404);call('/feed/'+f['id'],'DELETE',token=t);assert call('/learning/digest',token=t)['xp']==0;assert len(call('/studio/runtimes',token=t))==6;assert isinstance(call('/studio/providers',token=t),list)
call('/auth/logout','POST',token=t);call('/auth/me',token=t,expected=401); print(f'PASS {count} v4 HTTP checks')
