"""API integration test. Runs on disposable local/staging DB; opt into mock-provider assertions only on test doubles."""
import json, urllib.request, urllib.error, uuid, os, subprocess, shlex
BASE=os.getenv("ACADEMY_API","http://localhost:8080/api/v1")
PASSWORD="local-test-password"
count=0
def req(path, token=None, method="GET", data=None, expected=200,extra=None):
    global count
    headers=dict(extra or {})
    if token: headers["Authorization"]="Bearer "+token
    if data is not None: headers["Content-Type"]="application/json"
    request=urllib.request.Request(BASE+path,data=None if data is None else json.dumps(data).encode(),method=method,headers=headers)
    try:
        with urllib.request.urlopen(request,timeout=120) as res:
            status=res.status;raw=res.read();body=json.loads(raw) if raw else None;response_headers=res.headers
    except urllib.error.HTTPError as e:
        status=e.code;raw=e.read()
        try:body=json.loads(raw)
        except Exception:body=raw.decode()
        response_headers=e.headers
    assert status==expected,(path,status,body)
    count+=1
    print("PASS",method,path,status,flush=True)
    return body,response_headers
def call(*args,**kwargs):return req(*args,**kwargs)[0]
def account():
    email=f"smoke-{uuid.uuid4()}@example.test"
    r=call("/auth/register",method="POST",data={"email":email,"displayName":"Smoke Test","password":PASSWORD,"level":"BEGINNER"})
    return r["token"],email,r["user"]["id"]
preflight={"Origin":"http://localhost:3000","Access-Control-Request-Method":"POST","Access-Control-Request-Headers":"content-type,authorization"}
_,h=req("/auth/register",method="OPTIONS",extra=preflight)
assert h["Access-Control-Allow-Origin"]=="http://localhost:3000"
req("/auth/register",method="OPTIONS",expected=403,extra={**preflight,"Origin":"https://untrusted.example"})
assert len(call("/modules"))==13
token,email,uid=account();other,other_email,other_uid=account()
call("/auth/login",method="POST",data={"email":email,"password":"bad-password"},expected=401)
assert call("/auth/me",token)["id"]==uid
modules=call("/modules",token)
assert len(modules)==13 and sum(m["lessonCount"] for m in modules)==187
assert sum(m["status"]=="PUBLISHED" for m in modules)==13
assert all(m["estimatedMinutes"]>0 and m["prerequisites"] for m in modules)
assert len(call("/modules/core-java/lessons",token))>=10
assert len(call("/modules/spring-boot/lessons",token))>=8
editions=call("/editions",token)
assert [e["version"] for e in editions if e["status"]=="AVAILABLE"]==[8,11,17,21,25,27]
assert next(e for e in editions if e["version"]==21)["lessonCount"]==187
assert len(call("/modules?edition=17",token))==13
assert call("/modules/core-java/lessons?edition=25",token)
assert call("/lessons/java-basics?edition=25",token)
seen=set()
for module in modules:
    ls=call("/modules/"+module["slug"]+"/lessons?edition=21",token)
    assert len(ls)>=(10 if module["slug"]=="core-java" else 8)
    for item in ls:
        detail=call("/lessons/"+item["slug"]+"?edition=21",token)
        diagram=json.loads(detail["diagramJson"])
        assert 3<=len(diagram["stages"])<=6 
        assert all(x["label"] and x["note"] for x in diagram["stages"])
        seen.add(item["slug"])
        assert detail["practice"] and detail["contentMarkdown"]
        qs=call("/learning/lessons/"+detail["id"]+"/quiz",token)
        assert len(qs)>=1 and all("correct_option" not in q for q in qs)
assert len(seen)==187
feed=call("/discovery",token)
assert feed["daily"]["slug"] and "bot" in feed
assert call("/discovery/videos/java-basics",token)==[] # no unreviewed videos leak
call("/discovery/videos/nonsense",token,expected=404)

lesson=call("/lessons/java-basics",token);lid=lesson["id"]
prefix=f"/learning/lessons/{lid}"
assert lesson["completionPercent"]==0
call(prefix+"/progress",token,"PUT",{"completionPercent":100})
call(prefix+"/progress",token,"PUT",{"completionPercent":100})
call(prefix+"/progress",token,"PUT",{"completionPercent":10})
call(prefix+"/note",token,"PUT",{"note":"test note <script>safe text</script>","bookmarked":True})
questions=call(prefix+"/quiz",token)
assert len(questions)==8 and all("correctOption" not in q and "correct_option" not in q for q in questions)
call(prefix+"/quiz",token,"POST",{"answers":[1]},expected=400)
result=call(prefix+"/quiz",token,"POST",{"answers":[0]*len(questions)})
correct=[x["correctOption"] for x in result["feedback"]]
assert result["score"]<100
for _ in range(2):assert call(prefix+"/quiz",token,"POST",{"answers":correct})["score"]==100
d=call("/learning/dashboard",token)
assert d["completed"]==1 and d["xp"]==50 and d["attempts"]==3 and d["streak"]==1 and d["weakTopics"][0]["slug"]=="java-basics"
assert d["next"][0]["slug"]!="java-basics" and d["dueReviews"]==0
assert call("/learning/reviews",token)==[]
if os.getenv("REVIEW_FIXTURE_CMD"):
    missed=next(q for q,c in zip(questions,correct) if c!=0)
    correct_option=correct[questions.index(missed)]
    for stage,days in [(1,2),(2,4),(3,0)]:
        subprocess.run(shlex.split(os.environ["REVIEW_FIXTURE_CMD"])+[uid,missed["id"]],check=True)
        due=call("/learning/reviews",token);assert any(q["id"]==missed["id"] for q in due)
        assert not any(q["id"]==missed["id"] for q in call("/learning/reviews",other))
        review=call("/learning/reviews/"+missed["id"],token,"POST",{"option":correct_option})
        assert review["correct"] and review["nextInDays"]==days and review["completed"]==(stage==3)
call("/learning/reviews/"+questions[0]["id"],token,"POST",{"option":1},expected=404)
assert call("/lessons/java-basics",token)["bookmarked"]
assert call("/lessons/java-basics",other)["completionPercent"]==0 and call("/lessons/java-basics",other)["note"]==""
settings=call("/account",token);slug=settings["portfolioSlug"]
call("/portfolio/"+slug,expected=404)
payload={"displayName":"Updated Learner","email":email,"level":"EXPERIENCED","dailyGoal":80,"theme":"light","learningGoal":"INTERVIEW","timezone":"America/New_York","portfolioPublic":True}
call("/account",token,"PUT",{**payload,"email":"bad-new@example.test"},expected=400)
profile=call("/account",token,"PUT",payload)
assert profile["displayName"]=="Updated Learner" and profile["dailyGoal"]==80
assert call("/auth/me",token)["displayName"]=="Updated Learner"
public=call("/portfolio/"+slug)
assert public["name"]=="Updated Learner" and "email" not in public and "notes" not in public
assert call("/career",token)["readiness"]>=0
assert call("/account/export",token)["notes"][0]["slug"]=="java-basics"
note=call("/account/notes",token)[0]
assert call("/account/notes/import",other,"POST",{"notes":[note]})["imported"]==1
assert call("/account/notes/import",other,"POST",{"notes":[note]})["skipped"]==1
assert call("/account/notes",other)[0]["note"]==note["note"]
labs=call("/studio/labs",token)
assert len(labs)==6
call("/studio/labs/"+labs[0]["id"]+"/tasks/0",token,"PUT",{"completed":True})
assert 0 in call("/studio/labs",token)[0]["completed"]
interviews=call("/interview",token);assert len(interviews)>=106 and all("seniority" in x for x in interviews)
call("/interview/attempts",token,"POST",{"lessonId":lid,"rating":4,"elapsedSeconds":23})
assert call("/career",token)["interviewAttempts"]==1
post=call("/community/"+lid,token,"POST",{"body":"Test question"})["id"]
assert call("/community/"+lid,token)[0]["status"]=="PENDING"
assert call("/community/"+lid,other)==[]
call("/community/posts/"+post,other,"DELETE",expected=404)
call("/community/posts/"+post,token,"DELETE")
assert call("/community/"+lid,token)==[]
ex=call("/studio/exercises/"+lid,token)[0]
assert len(ex["examples"])==1 and "expected" in ex["examples"][0]
caps=call("/studio/capabilities",token);call("/studio/usage",token)
if os.getenv("MOCK_PROVIDERS")=="1":
    assert caps["execution"] and caps["ai"]
    r=call("/studio/run",token,"POST",{"source":"CORRECT_TEST_FIXTURE","stdin":"Ada"});assert r["stdout"]=="Hello, Ada!\n"
    failed=call("/studio/exercises/"+ex["id"]+"/grade",token,"POST",{"source":"COMPILER_ERROR_FIXTURE"})
    assert failed["passed"]==0 and "actual" not in failed["feedback"][1]
    for _ in range(2):
        passed=call("/studio/exercises/"+ex["id"]+"/grade",token,"POST",{"source":"CORRECT_TEST_FIXTURE"})
        assert passed["passed"]==passed["total"]==3
    assert call("/learning/dashboard",token)["xp"]==90
    assert call("/studio/exercises/"+lid,token)[0]["solved"]
    r=call("/studio/tutor",token,"POST",{"question":"CONTEXT_TEST","mode":"REVIEWER","lessonId":lid,"code":"int x=1;","error":"error","includeMistakes":True,"action":"REVIEW"})
    assert "Test provider" in r["reply"]
    assert len(call("/studio/tutor",token))==2
    explain={"question":"Explain this lesson","mode":"TEACHER","lessonId":lid,"action":"EXPLAIN","includeMistakes":False}
    call("/studio/tutor",token,"POST",explain)
    remaining=call("/studio/usage",token)["aiRemaining"]
    call("/studio/tutor",token,"POST",explain)
    assert call("/studio/usage",token)["aiRemaining"]==remaining
    # Test-only low configured cap. Exhaust via actual, non-cacheable requests.
    if os.getenv("TEST_CAPS")=="1":
        for _ in range(remaining):call("/studio/tutor",token,"POST",{"question":"Test quota","mode":"TEACHER","action":"ASK"})
        call("/studio/tutor",token,"POST",{"question":"Test quota","mode":"TEACHER","action":"ASK"},expected=429)
elif not caps["execution"]:
    call("/studio/run",token,"POST",{"source":"public class Main{}","stdin":""},expected=503)
if not caps["ai"]:call("/studio/tutor",token,"POST",{"question":"Hello","mode":"TEACHER"},expected=503)
# Logout and password rotation revoke all sessions.
second=call("/auth/login",method="POST",data={"email":email,"password":PASSWORD})["token"]
call("/account/password",token,"POST",{"currentPassword":PASSWORD,"newPassword":"replacement-test-password"})
call("/auth/me",token,expected=401);call("/auth/me",second,expected=401)
token=call("/auth/login",method="POST",data={"email":email,"password":"replacement-test-password"})["token"]
call("/account/logout-all",token,"POST");call("/auth/me",token,expected=401)
token=call("/auth/login",method="POST",data={"email":email,"password":"replacement-test-password"})["token"]
call("/account/delete",token,"POST",{"password":"replacement-test-password","confirmation":"DELETE"})
call("/portfolio/"+slug,expected=404)
call("/auth/me",token,expected=401)
# Actual IP/account login limit: 10 attempts in ten minutes, counted even on invalid credentials.
for _ in range(10): call("/auth/login",method="POST",data={"email":"rate-"+other_email,"password":"bad-password"},expected=401)
call("/auth/login",method="POST",data={"email":"rate-"+other_email,"password":"bad-password"},expected=429)
call("/auth/logout",other,"POST");call("/auth/me",other,expected=401)
other=call("/auth/login",method="POST",data={"email":other_email,"password":PASSWORD})["token"]
call("/account/delete",other,"POST",{"password":PASSWORD,"confirmation":"DELETE"})
print(f"{count} HTTP checks passed.")
