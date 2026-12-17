#!/usr/bin/env python3
"""Integration with canned local HTTP responses only, never functional sandbox/AI proof."""
import os, urllib.request,json,uuid
assert os.getenv('MOCK_PROVIDERS')=='1', 'Refusing to test with real providers'
BASE=os.getenv('ACADEMY_API','http://127.0.0.1:8080/api/v1')
def call(path,method='GET',body=None,token=None):
 headers={'Content-Type':'application/json'}
 if token:headers['Authorization']='Bearer '+token
 with urllib.request.urlopen(urllib.request.Request(BASE+path,method=method,headers=headers,data=json.dumps(body).encode() if body is not None else None),timeout=90) as r:return json.load(r)
t=call('/auth/register','POST',{'email':f'provider-{uuid.uuid4()}@example.test','displayName':'Provider test','password':'local-test-password','level':'BEGINNER'})['token']
try:
 d=call('/practice/duplicates',token=t);assert d['executionEnabled'];payload={'source':'V4_DUPLICATES_FIXTURE'}
 r=call('/practice/duplicates/run','POST',{**payload,'stdin':'101 205 101 309 205'},t);assert r['stdout']=='2'
 for i in range(2):
  grade=call('/practice/duplicates/grade','POST',payload,t);assert grade['passed']==grade['total']==3;assert 'actual' not in grade['feedback'][1]
 assert call('/learning/dashboard',token=t)['xp']==40
 assert len(call('/practice/duplicates',token=t)['attempts'])==2
 p=call('/studio/providers',token=t);assert {x['id'] for x in p}=={'primary','alternate'}
 for provider in ['primary','alternate']:
  r=call('/studio/tutor','POST',{'question':'Test question','mode':'TEACHER','action':'ASK','provider':provider},t)
  assert ('Alternate test provider' if provider=='alternate' else 'Test provider response') in r['reply']
 print('PASS fixture grading, hidden-result privacy, idempotent XP, history, and both AI provider adapters')
finally:call('/account/delete','POST',{'password':'local-test-password','confirmation':'DELETE'},t)
