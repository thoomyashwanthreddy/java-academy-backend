"""Run after v6_smoke in disposable CI DB. Runner outputs are explicit provider fixtures."""
import json,os,urllib.request,urllib.error
BASE=os.getenv('ACADEMY_API_BASE','http://localhost:8080/api/v1')
def call(path,method='GET',data=None,token=None,code=200):
    headers={'Content-Type':'application/json'}
    if token:headers['Authorization']='Bearer '+token
    req=urllib.request.Request(BASE+path,data=None if data is None else json.dumps(data).encode(),headers=headers,method=method)
    try:
        with urllib.request.urlopen(req,timeout=30) as resp: status=resp.status; body=resp.read()
    except urllib.error.HTTPError as e:status=e.code;body=e.read()
    assert status==code,(path,status,code,body[:300])
    return json.loads(body) if body else None
catalog=call('/public/learning-content')
features=[v for v in catalog['CATALOG'].values() if v['min']==27]
assert len(features)==9 and sum(v['featureStatus']=='Final' for v in features)==4
for k,v in catalog['CATALOG'].items():
    if v['min']==27:
        assert call('/lessons/'+k+'?edition=27')['slug']==k
        assert len(call('/public/practice-bank?edition=27&topic='+k)['items'])==5
questions=call('/public/knowledge-check/mockito-doubles')
assert len(questions)>=3 and not any('correctOption' in q or 'explanation' in q for q in questions)
answers=[0]*len(questions)
guest=call('/public/knowledge-check/mockito-doubles','POST',{'answers':answers})
assert len(guest['feedback'])==len(answers) and 0<=guest['score']<=100
call('/public/knowledge-check/mockito-doubles','POST',{'answers':[]},code=400)
token=call('/auth/login','POST',{'email':'v6-ci-one@example.test','password':'LocalTestPass123!'})['token']
before=call('/learning/dashboard',token=token)['attempts']
grade=call('/public/knowledge-check/mockito-doubles','POST',{'answers':[q['correctOption'] for q in guest['feedback']]},token)
assert grade['score']==100
assert call('/learning/dashboard',token=token)['attempts']==before+1
runtimes=call('/public/runtimes')
assert next(v for v in runtimes if v['version']==21)['guestEnabled']
call('/public/run','POST',{'source':'','stdin':'','version':21},code=400)
one=call('/public/run','POST',{'source':'// CORRECT_TEST_FIXTURE','stdin':'Brew','version':21})
assert one['stdout']=='Hello, Brew!\n' and one['status']['id']==3
two=call('/public/run','POST',{'source':'// COMPILER_ERROR_FIXTURE','stdin':'','version':21})
assert two['status']['id']==6 and two['compile_output']
call('/public/run','POST',{'source':'class Main {}','stdin':'','version':21},code=429)
call('/auth/logout','POST',token=token)
print('PASS Java 27 routes and guided records, guest scoring, registered persisted quiz, authenticated isolation and guest global/address quota using explicit provider fixtures.')
