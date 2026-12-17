package com.academy.learning;
import com.academy.auth.AuthService.Profile;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.util.*;
@RestController @RequestMapping("/api/v1")
public class CareerController {
 private final JdbcTemplate db;
 public CareerController(JdbcTemplate db){this.db=db;}
 record Rating(@NotNull UUID lessonId,@NotNull @Min(1) @Max(5) Integer rating,@NotNull @Min(0) @Max(3600) Integer elapsedSeconds){}
 @PostMapping("/interview/attempts") Map<String,Boolean> attempt(@AuthenticationPrincipal Profile u,@Valid @RequestBody Rating r){
  if(!Boolean.TRUE.equals(db.queryForObject("SELECT EXISTS(SELECT 1 FROM lessons WHERE id=?)",Boolean.class,r.lessonId())))throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Question not found.");
  db.update("INSERT INTO interview_attempts(id,user_id,lesson_id,rating,elapsed_seconds) VALUES(?,?,?,?,?)",UUID.randomUUID(),u.id(),r.lessonId(),r.rating(),r.elapsedSeconds());StudyService.record(db,u.id());return Map.of("ok",true);
 }
 @GetMapping("/career") Map<String,Object> career(@AuthenticationPrincipal Profile u){return portfolio(u.id(),false);}
 @GetMapping("/portfolio/{slug}") Map<String,Object> publicPortfolio(@PathVariable UUID slug){
  var ids=db.queryForList("SELECT id FROM users WHERE portfolio_slug=? AND portfolio_public",UUID.class,slug);
  if(ids.isEmpty())throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Portfolio is private or unavailable.");
  return portfolio(ids.getFirst(),true);
 }
 private Map<String,Object> portfolio(UUID id,boolean publicView){
  var profile=db.queryForMap("SELECT display_name AS name,portfolio_slug AS slug,portfolio_public AS published FROM users WHERE id=?",id);
  var modules=db.queryForList("""
    SELECT m.title,count(l.id)::int AS total,count(l.id) FILTER(WHERE p.completion_percent=100)::int AS complete FROM modules m JOIN lessons l ON l.module_id=m.id
    LEFT JOIN lesson_progress p ON p.user_id=? AND p.lesson_id=l.id WHERE m.status='PUBLISHED' GROUP BY m.id ORDER BY m.sort_order
    """,id);
  var labs=db.queryForList("""
    SELECT l.title,count(c.task_index)::int AS complete,cardinality(string_to_array(l.checklist,E'\\n')) AS total FROM labs l
    LEFT JOIN lab_checks c ON c.lab_id=l.id AND c.user_id=? GROUP BY l.id ORDER BY l.title
    """,id);
  int xp=db.queryForObject("SELECT coalesce(sum(points),0)::int FROM xp_ledger WHERE user_id=?",Integer.class,id);
  int mastery=db.queryForObject("SELECT coalesce(round(avg(best)),0)::int FROM (SELECT max(score) best FROM quiz_attempts q JOIN lessons l ON l.id=q.lesson_id JOIN modules m ON m.id=l.module_id WHERE q.user_id=? AND m.status='PUBLISHED' GROUP BY q.lesson_id) t",Integer.class,id);
  int total=modules.stream().mapToInt(m->((Number)m.get("total")).intValue()).sum(), complete=modules.stream().mapToInt(m->((Number)m.get("complete")).intValue()).sum();
  int labDone=labs.stream().mapToInt(m->Objects.equals(m.get("total"),m.get("complete"))?1:0).sum();
  // Self-reported labs and lesson completions are educational signals, not employment certification.
  int readiness=(int)Math.round(50.0*complete/Math.max(total,1)+.3*mastery+20.0*labDone/Math.max(labs.size(),1));
  var result=new LinkedHashMap<String,Object>(profile);result.put("modules",modules);result.put("labs",labs);result.put("xp",xp);result.put("readiness",readiness);
  if(!publicView)result.put("interviewAttempts",db.queryForObject("SELECT count(*)::int FROM interview_attempts WHERE user_id=?",Integer.class,id));
  return result;
 }
}
