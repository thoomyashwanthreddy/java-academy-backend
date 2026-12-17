#!/usr/bin/env python3
"""Run after startup on a disposable DB. Does not require an AI or execution provider."""
import json,urllib.request,urllib.error,uuid,os
base=os.getenv('ACADEMY_API','http://localhost:8080/api/v1')
def call(path,token='',method='GET',payload=None,status=200):
 req=urllib.request.Request(base+path,method=method,headers={'Content-Type':'application/json',**({'Authorization':'Bearer '+token} if token else {})},data=json.dumps(payload).encode() if payload is not None else None)
 try:
  with urllib.request.urlopen(req,timeout=60) as r: code=r.status;data=r.read()
 except urllib.error.HTTPError as e: code=e.code;data=e.read()
 assert code==status,(path,code,data[:300]);return json.loads(data) if data else None
def register():
 return call('/auth/register',method='POST',payload={'email':f'v52-{uuid.uuid4()}@example.test','displayName':'V52 Learner','password':'test-only-password-123','level':'BEGINNER'})['token']
s=call('/public/practice-bank/stats')
assert s['total']==1017 and s['runnerBacked']==24 and len(s['topics'])==198 and len(s['modules'])==13
assert len(call('/modules?edition=27'))==13
assert call('/lessons/java27-structured-concurrency?edition=27')['featureStatus']
call('/lessons/java27-structured-concurrency?edition=21',status=404)
assert len(call('/learning/evolution/java-basics'))==6
a=call('/public/practice-bank?edition=27&page=1&size=30')
assert len(a['items'])==30 and a['total']==1017
last=call('/public/practice-bank?edition=27&page=34&size=30')
assert len(last['items'])==27
assert not {x['id'] for x in a['items']} & {x['id'] for x in last['items']}
for level in ['Beginner','Intermediate','Advanced']:
 h=call('/public/practice-bank?topic=java-basics&difficulty='+level)
 assert h['items'] and all(x['difficulty']==level for x in h['items'])
guided=next(x for x in a['items'] if not x['codingId']);id=guided['id']
path='/public/practice-bank/'+id
detail=call(path);p=json.loads(detail['payload'])
assert not any(x in p for x in ['solution','hints','explain','harness','tests'])
call('/practice-bank/'+id+'/solution',status=401)
t=register();other=register()
assert call('/practice-bank/'+id+'/hint?count=1',t)
assert call('/practice-bank/'+id+'/solution',t)['solution']
call('/practice-bank/'+id+'/review',t,'PUT',{'answer':'My original approach','reviewed':True})
assert call(path,t)['reviewed'] and call(path,t)['answer']=='My original approach'
assert not call(path,other)['reviewed'] and not call(path)['answer']
call('/practice-bank/'+id+'/review',t,'PUT',{'answer':'','reviewed':True},400)
assert len(call('/studio/runtimes',t))==6
ref=call('/public/practice-bank/first-repeated-event',t);assert ref['codingId']=='first-repeated-event'
code=call('/practice/'+ref['codingId'],t);assert code['tests'] and 'harness' not in code and 'solution' not in code
if not code['executionEnabled']:call('/practice/'+ref['codingId']+'/grade',t,'POST',{'source':code['starter'],'stdin':''},503)
call('/auth/logout',t,'POST');call('/auth/me',t,status=401)
print('PASS V5.2 API integration smoke: catalog, editions, paging, levels, review ownership, protected solutions, runner gating, logout')
