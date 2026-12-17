"""Test ONLY on disposable DB with test provider. Requires psql and PG* environment variables."""
import os,json,urllib.request,subprocess,time,uuid
assert os.getenv("MOCK_PROVIDERS")=="1","Refusing to run against real providers"
BASE=os.getenv("ACADEMY_API","http://localhost:8080/api/v1")
def api(path,method="GET",body=None,token=None):
    hdr={"Content-Type":"application/json"}
    if token:hdr["Authorization"]="Bearer "+token
    request=urllib.request.Request(BASE+path,data=json.dumps(body).encode() if body is not None else None,headers=hdr,method=method)
    with urllib.request.urlopen(request,timeout=20) as response:return json.load(response)
def sql(statement):
    return subprocess.check_output(["psql","-v","ON_ERROR_STOP=1","-At","-c",statement],text=True).strip()
acct=api("/auth/register","POST",{"email":f"curator-{uuid.uuid4()}@example.test","displayName":"Discovery test","password":"local-test-password","level":"BEGINNER"})
token=acct["token"]
try:
    for _ in range(30):
        discovery=api("/discovery",token=token)
        if len(discovery["updates"])==5 and discovery["bot"]["lastSuccess"]:break
        time.sleep(1)
    else:raise AssertionError(discovery)
    assert all("draft" not in u["url"] for u in discovery["updates"])
    assert api("/discovery/videos/java-basics",token=token)==[]
    assert sql("SELECT count(*) FROM discovery_feed")=="5"
    assert sql("SELECT count(*) FROM lesson_videos v JOIN lessons l ON l.id=v.lesson_id WHERE l.slug='java-basics' AND v.review_status='PENDING'")=="2"
    assert sql("SELECT max(views) FROM lesson_videos v JOIN lessons l ON l.id=v.lesson_id WHERE l.slug='java-basics'")=="10000"
    where="WHERE lesson_id=(SELECT id FROM lessons WHERE slug='java-basics') AND video_id='TESTvideo01'"
    sql("UPDATE lesson_videos SET review_status='APPROVED',reviewed_at=now() "+where)
    videos=api("/discovery/videos/java-basics",token=token)
    assert len(videos)==1 and videos[0]["views"]==10000
    sql("UPDATE lesson_videos SET checked_at=now()-interval '29 days 1 hour' "+where)
    assert api("/discovery/videos/java-basics",token=token)==[]
    print("PASS discovery feed, no draft releases, pending video privacy, rank, approval, stale suppression")
finally:
    sql("UPDATE lesson_videos SET review_status='PENDING',reviewed_at=NULL,checked_at=now() WHERE video_id='TESTvideo01'")
    api("/account/delete","POST",{"password":"local-test-password","confirmation":"DELETE"},token)
