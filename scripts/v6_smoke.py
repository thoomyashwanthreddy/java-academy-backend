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
guest_lesson=call('/lessons/collections?edition=21')
assert guest_lesson['slug']=='collections' and guest_lesson['completionPercent']==0 and not guest_lesson['bookmarked'] and guest_lesson['note']==''
public=call('/public/learning-content')
assert len(public['CATALOG'])==198 and len(public['BANK'])==1017
challenge_ids = [c['codingId'] for c in public['NEW_CHALLENGES'].values()]
assert len(challenge_ids) == 30
assert len(set(challenge_ids)) == 30
assert sum(c.startswith('v6-') for c in challenge_ids) == 6
assert sum(c.startswith('v7-') for c in challenge_ids) == 6
assert sum(c.startswith('v7x-') for c in challenge_ids) == 18
assert sum(b['grading']=='runner-required' for b in public['BANK'])==24
assert call('/public/practice-bank/stats')['total']==1017
assert call('/public/practice-bank/stats')['runnerBacked']==24
page=call('/public/practice-bank?size=10')
assert page['total']==1017 and len(page['items'])==10
item=next(b for b in public['BANK'] if b['grading']!='runner-required')
assert call('/public/practice-bank/'+item['id'])['reviewed']==False
assert isinstance(call('/practice-bank/'+item['id']+'/hint'),list)
assert 'solution' in call('/practice-bank/'+item['id']+'/solution')
assert next(e for e in call('/public/catalog')['editions'] if e['version']==27)['status']=='AVAILABLE'
assert len(call('/modules?edition=27'))==13
assert call('/public/practice-bank?edition=27')['total']==1017
call('/academy/v6/state',expect=401)
call('/academy/v6/lesson/complete','PUT',{'slug':'collections'},expect=401)
call('/practice-bank/'+item['id']+'/review','PUT',{'answer':'guest write','reviewed':True},expect=401)
call('/practice/v6-rolling/grade','POST',{'code':'invalid'},expect=401)
call('/studio/run','POST',{'code':'invalid'},expect=401)
call('/feed','POST',{'title':'guest','body':'guest text','category':'IDEA'},expect=401)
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
call('/academy/v6/state/v61-drafts','PUT',{'draft-duplicate-transactions':'class Example {}'},one)
assert call('/academy/v6/state',token=one)['v61-drafts']['draft-duplicate-transactions']=='class Example {}'
assert not call('/academy/v6/state',token=two).get('v61-drafts')
call('/academy/v6/state/v61-drafts','PUT',{'draft-invalid':'x'*8001},one,expect=400)
call('/academy/v6/lesson/complete','PUT',{'slug':'collections'},one)
assert 'collections' in call('/academy/v6/state',token=one)['completed']
assert 'collections' not in call('/academy/v6/state',token=two)['completed']
assert call('/lessons/collections?edition=21')['completionPercent']==0
assert call('/lessons/collections?edition=21',token=one)['completionPercent']==100
assert call('/lessons/collections?edition=21',token=two)['completionPercent']==0
call('/academy/v6/lesson/bookmark','PUT',{'slug':'collections','bookmarked':True},one)
assert any(x.endswith('/collections') for x in call('/academy/v6/state',token=one)['v54-bookmarks'])
assert call('/practice/v6-rolling',token=one)['id']=='v6-rolling'
call('/auth/logout','POST',token=one)
call('/academy/v6/state',token=one,expect=401)
print('PASS: public browsing, restricted mutations, released counts, Java 27 release, verified login, two-user isolation, draft, progress, bookmark, challenge and revocation.')
