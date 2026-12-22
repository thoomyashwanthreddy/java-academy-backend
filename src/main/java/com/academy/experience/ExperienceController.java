package com.academy.experience;
import com.academy.auth.AuthService.Profile;
import com.academy.common.UsageLimits;
import com.academy.learning.StudyService;
import com.academy.studio.RunnerService;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;
import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.util.*;
@RestController @RequestMapping("/api/v1")
public class ExperienceController {
 private final JdbcTemplate db;private final RunnerService runner;private final UsageLimits limits;private final int runLimit;
 public ExperienceController(JdbcTemplate db,RunnerService runner,UsageLimits limits,@Value("${academy.run-daily-limit}") int runLimit){this.db=db;this.runner=runner;this.limits=limits;this.runLimit=runLimit;}
 private void edition(int version){if(!Set.of(8,11,17,21,25,27).contains(version))throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Unknown Java edition.");}
 private Map<String,Object> problem(String id){return db.queryForList("SELECT * FROM coding_problems WHERE version<=27 AND id=?",id).stream().findFirst().orElseThrow(()->new ResponseStatusException(HttpStatus.NOT_FOUND,"Challenge not found"));}
 @GetMapping("/public/catalog") Map<String,Object> catalog(){
  return Map.of("editions",db.queryForList("SELECT e.version,e.title,e.summary,e.status,count(el.lesson_id) FILTER(WHERE e.status='AVAILABLE')::int AS \"lessonCount\" FROM java_editions e LEFT JOIN edition_lessons_v52 el ON el.version=e.version GROUP BY e.version ORDER BY CASE WHEN e.version=21 THEN 0 ELSE 1 END,e.version DESC"),
    "modules",db.queryForList("SELECT slug,title,description,sort_order AS \"sortOrder\",accent FROM modules ORDER BY sort_order"),
    "practice",db.queryForList("SELECT e.version,p.difficulty,count(*)::int AS total FROM java_editions e JOIN practice_catalog p ON p.min_version<=e.version WHERE e.status='AVAILABLE' GROUP BY e.version,p.difficulty ORDER BY e.version,p.difficulty"),
    "news",db.queryForList("SELECT source,title,url,published_at AS \"publishedAt\" FROM discovery_feed ORDER BY published_at DESC LIMIT 6"));
 }
 @GetMapping("/public/catalog/{version}") List<Map<String,Object>> preview(@PathVariable int version){edition(version);
  return db.queryForList("SELECT m.slug,m.title,m.description,count(l.id)::int AS \"lessonCount\" FROM modules m LEFT JOIN lessons l ON l.module_id=m.id AND EXISTS (SELECT 1 FROM edition_lessons_v52 e WHERE e.version=? AND e.lesson_id=l.id) GROUP BY m.id ORDER BY m.sort_order",version);
 }
 @GetMapping("/public/search") Map<String,Object> search(@RequestParam(defaultValue="") String q,@RequestParam(defaultValue="21") int version){
  edition(version);String term=q.strip().toLowerCase(Locale.ROOT);if(term.length()<2||term.length()>100)return Map.of("lessons",List.of(),"problems",List.of(),"news",List.of(),"interviews",List.of());
  return Map.of("lessons",db.queryForList("SELECT l.slug,l.title,l.summary,m.title AS module FROM lessons l JOIN edition_lessons_v52 e ON e.lesson_id=l.id JOIN modules m ON l.module_id=m.id WHERE e.version=? AND position(? in lower(l.title||' '||l.summary||' '||m.title))>0 ORDER BY m.sort_order,l.sort_order LIMIT 30",version,term),
   "problems",db.queryForList("SELECT p.id,p.title,l.title AS topic,p.min_version AS version,p.difficulty FROM practice_catalog p JOIN lessons l ON l.id=p.lesson_id WHERE p.min_version<=? AND position(? in lower(p.title||' '||l.title))>0 ORDER BY p.title LIMIT 30",version,term),
   "news",db.queryForList("SELECT source,title,url FROM discovery_feed WHERE position(? in lower(title))>0 ORDER BY published_at DESC LIMIT 10",term),
   "interviews",db.queryForList("SELECT l.slug,l.title,l.interview_question AS question FROM lessons l JOIN edition_lessons_v52 e ON e.lesson_id=l.id WHERE e.version=? AND position(? in lower(l.interview_question))>0 ORDER BY l.title LIMIT 15",version,term));
 }
 @GetMapping("/learning/evolution/{slug}") List<Map<String,Object>> evolution(@PathVariable String slug){
  return db.queryForList("SELECT e.version,e.explanation,e.feature_status AS status,e.example,e.expected FROM lesson_evolution e JOIN lessons l ON l.id=e.lesson_id WHERE l.slug=? ORDER BY e.version",slug);
 }
 @GetMapping("/public/practice") List<Map<String,Object>> publicProblems(@RequestParam(defaultValue="21") int version){edition(version);return db.queryForList("SELECT id,version,difficulty,title,topic,context FROM coding_problems WHERE version=? ORDER BY difficulty,title",version);}
 @GetMapping("/practice") List<Map<String,Object>> problems(@AuthenticationPrincipal Profile u,@RequestParam(defaultValue="21") int version){
  edition(version);return db.queryForList("SELECT p.id,p.version,p.difficulty,p.title,p.topic,p.context,EXISTS(SELECT 1 FROM coding_attempts a WHERE a.problem_id=p.id AND a.user_id=? AND a.passed=a.total) AS solved FROM coding_problems p WHERE version=? ORDER BY CASE difficulty WHEN 'Beginner' THEN 1 WHEN 'Intermediate' THEN 2 ELSE 3 END,title",u.id(),version);
 }
 @GetMapping("/practice/daily") Map<String,Object> daily(@RequestParam(defaultValue="21") int version){
  edition(version);return db.queryForList("""
  SELECT id,title,difficulty,topic,version FROM coding_problems WHERE version=? ORDER BY id
  LIMIT 1 OFFSET (SELECT mod((now() AT TIME ZONE 'UTC')::date-date '2020-01-01',greatest(count(*)::int,1)) FROM coding_problems WHERE version=?)
  """,version,version).stream().findFirst().orElse(Map.of());
 }
 @GetMapping("/practice/{id}") Map<String,Object> detail(@PathVariable String id,@AuthenticationPrincipal Profile u){
  Map<String,Object> p=new LinkedHashMap<>(problem(id));p.remove("hints");p.remove("solution");p.remove("explanation");p.remove("complexity");p.remove("harness");
  p.put("executionEnabled",runner.enabled(((Number)p.get("version")).intValue()));
  p.put("tests",db.queryForList("SELECT stdin,expected FROM coding_tests WHERE problem_id=? AND visible ORDER BY test_index",id));
  p.put("attempts",db.queryForList("SELECT id,passed,total,created_at AS \"createdAt\" FROM coding_attempts WHERE problem_id=? AND user_id=? ORDER BY created_at DESC LIMIT 10",id,u.id()));
  return p;
 }
 @GetMapping("/practice/{id}/hints") List<String> hints(@PathVariable String id,@RequestParam(defaultValue="1") int count){
  problem(id);if(count<1||count>3)throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Hint count must be 1–3.");
  return db.queryForList("SELECT unnest(hints[1:?]) FROM coding_problems WHERE version<=27 AND id=?",String.class,count,id);
 }
 @GetMapping("/practice/{id}/solution") Map<String,Object> solution(@PathVariable String id){problem(id);return db.queryForMap("SELECT solution,explanation,complexity FROM coding_problems WHERE version<=27 AND id=?",id);}
 record Attempt(@NotBlank @Size(max=17000) String source,@Size(max=4000) String stdin){}
 @PostMapping("/practice/{id}/run") Map<String,Object> run(@PathVariable String id,@AuthenticationPrincipal Profile u,@Valid @RequestBody Attempt a){
  var p=problem(id);int version=((Number)p.get("version")).intValue();runner.requireEnabled(version);limits.consume(u.id(),"execution",1,runLimit);
  String input=a.stdin()==null?"":a.stdin();
  var r=runner.run(a.source()+"\n"+p.get("harness"),input,version);return Map.of("status",r.description(),"statusId",r.statusId(),"stdout",r.stdout(),"stderr",r.stderr(),"compileOutput",r.compileOutput());
 }
 @PostMapping("/practice/{id}/grade") Map<String,Object> grade(@PathVariable String id,@AuthenticationPrincipal Profile u,@Valid @RequestBody Attempt a){
  var p=problem(id);int version=((Number)p.get("version")).intValue();runner.requireEnabled(version);
  var tests=db.queryForList("SELECT * FROM coding_tests WHERE problem_id=? ORDER BY test_index",id);
  int remaining=runner.sharedRemaining();if(remaining>=0&&remaining<tests.size())throw new ResponseStatusException(HttpStatus.TOO_MANY_REQUESTS,"Not enough shared execution credits for all test cases. Try again after the quota resets.");
  if(tests.isEmpty())throw new ResponseStatusException(HttpStatus.CONFLICT,"No test cases configured.");
  limits.consume(u.id(),"execution",tests.size(),runLimit);
  int passed=0;var result=new ArrayList<Map<String,Object>>();
  var executions=runner.runBatch(a.source()+"\n"+p.get("harness"),tests.stream().map(t->(String)t.get("stdin")).toList(),version);
  for(int i=0;i<tests.size();i++){var t=tests.get(i);var r=executions.get(i);
   boolean ok=RunnerService.matches(r,(String)t.get("expected"));if(ok)passed++;
   result.add(Boolean.TRUE.equals(t.get("visible"))?Map.of("case",t.get("test_index"),"passed",ok,"status",r.description(),"actual",r.stdout(),"compileOutput",r.compileOutput()):Map.of("case",t.get("test_index"),"passed",ok,"status",ok?"Passed":"Hidden test did not pass"));
  }
  db.update("INSERT INTO coding_attempts(id,user_id,problem_id,source,passed,total) VALUES(?,?,?,?,?,?)",UUID.randomUUID(),u.id(),id,a.source(),passed,tests.size());
  if(passed==tests.size())db.update("INSERT INTO xp_ledger(user_id,event_key,points) VALUES(?,?,40) ON CONFLICT DO NOTHING",u.id(),"coding:"+id);
  StudyService.record(db,u.id());return Map.of("passed",passed,"total",tests.size(),"feedback",result);
 }
 @GetMapping("/public/community") List<Map<String,Object>> community(){return db.queryForList("SELECT p.id,p.title,p.body,p.category,p.created_at AS \"createdAt\",u.display_name AS author FROM community_feed_posts p JOIN users u ON u.id=p.user_id WHERE p.status='VISIBLE' ORDER BY p.created_at DESC LIMIT 40");}
 @GetMapping("/feed/mine") List<Map<String,Object>> mine(@AuthenticationPrincipal Profile u){return db.queryForList("SELECT id,title,body,category,status,created_at AS \"createdAt\" FROM community_feed_posts WHERE user_id=? ORDER BY created_at DESC LIMIT 100",u.id());}
 record FeedPost(@NotBlank @Size(max=160) String title,@NotBlank @Size(max=8000) String body,@NotBlank String category){}
 @PostMapping("/feed") Map<String,Object> post(@AuthenticationPrincipal Profile u,@Valid @RequestBody FeedPost p){
  if(!Set.of("IDEA","ACHIEVEMENT","QUESTION","BLOG").contains(p.category()))throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid category");
  limits.consume(u.id(),"community",1,10);UUID id=UUID.randomUUID();db.update("INSERT INTO community_feed_posts(id,user_id,title,body,category) VALUES(?,?,?,?,?)",id,u.id(),p.title().trim(),p.body().trim(),p.category());return Map.of("id",id,"status","PENDING");
 }
 @DeleteMapping("/feed/{id}") Map<String,Boolean> delete(@PathVariable UUID id,@AuthenticationPrincipal Profile u){if(db.update("DELETE FROM community_feed_posts WHERE id=? AND user_id=?",id,u.id())==0)throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Post not found");return Map.of("ok",true);}
 record Report(@NotBlank @Size(max=250) String reason){}
 @PostMapping("/feed/{id}/report") Map<String,Boolean> report(@PathVariable UUID id,@AuthenticationPrincipal Profile u,@Valid @RequestBody Report r){limits.consume(u.id(),"reports",1,10);if(db.queryForObject("SELECT count(*) FROM community_feed_posts WHERE id=? AND status='VISIBLE'",Integer.class,id)==0)throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Post not found");db.update("INSERT INTO community_feed_reports(user_id,post_id,reason) VALUES(?,?,?) ON CONFLICT DO NOTHING",u.id(),id,r.reason());return Map.of("ok",true);}
 record Note(@NotBlank @Size(max=150) String title,@NotNull @Size(max=12000) String body){}
 @GetMapping("/notebook") Map<String,Object> notes(@AuthenticationPrincipal Profile u){return Map.of("notes",db.queryForList("SELECT id,title,body,updated_at AS \"updatedAt\" FROM developer_notebook WHERE user_id=? ORDER BY updated_at DESC LIMIT 200",u.id()),"lessonNotes",db.queryForList("SELECT l.title,l.slug,n.note,n.bookmarked FROM lesson_notes n JOIN lessons l ON l.id=n.lesson_id WHERE n.user_id=? AND (n.note<>'' OR n.bookmarked) ORDER BY l.title LIMIT 200",u.id()));}
 @PostMapping("/notebook") Map<String,Object> note(@AuthenticationPrincipal Profile u,@Valid @RequestBody Note n){limits.consume(u.id(),"notebook",1,100);UUID id=UUID.randomUUID();db.update("INSERT INTO developer_notebook(id,user_id,title,body) VALUES(?,?,?,?)",id,u.id(),n.title(),n.body());return Map.of("id",id);}
 @PutMapping("/notebook/{id}") Map<String,Boolean> update(@PathVariable UUID id,@AuthenticationPrincipal Profile u,@Valid @RequestBody Note n){if(db.update("UPDATE developer_notebook SET title=?,body=?,updated_at=now() WHERE id=? AND user_id=?",n.title(),n.body(),id,u.id())==0)throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Note not found");return Map.of("ok",true);}
 @DeleteMapping("/notebook/{id}") Map<String,Boolean> remove(@PathVariable UUID id,@AuthenticationPrincipal Profile u){if(db.update("DELETE FROM developer_notebook WHERE id=? AND user_id=?",id,u.id())==0)throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Note not found");return Map.of("ok",true);}
 @GetMapping("/learning/digest") Map<String,Object> digest(@AuthenticationPrincipal Profile u){
  return Map.of("news",db.queryForList("SELECT source,title,url,published_at AS \"publishedAt\" FROM discovery_feed WHERE published_at>=now()-interval '7 days' ORDER BY published_at DESC LIMIT 15"),
   "lessonsCompleted",db.queryForObject("SELECT count(DISTINCT lesson_id)::int FROM learning_events WHERE user_id=? AND event='complete' AND created_at>=now()-interval '7 days'",Integer.class,u.id()),
   "xp",db.queryForObject("SELECT coalesce(sum(points),0)::int FROM xp_ledger WHERE user_id=? AND created_at>=now()-interval '7 days'",Integer.class,u.id()),
   "challengesSolved",db.queryForObject("SELECT count(DISTINCT problem_id)::int FROM coding_attempts WHERE user_id=? AND passed=total AND created_at>=now()-interval '7 days'",Integer.class,u.id()));
 }
}
