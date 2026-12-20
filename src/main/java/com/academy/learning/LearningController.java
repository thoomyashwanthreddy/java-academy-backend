package com.academy.learning;
import com.academy.auth.AuthService.Profile;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.transaction.annotation.Transactional;
import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.util.*;
@RestController @RequestMapping("/api/v1/learning")
public class LearningController {
 private final JdbcTemplate db;
 public LearningController(JdbcTemplate db){this.db=db;}
 private void requireLesson(UUID id){if(!Boolean.TRUE.equals(db.queryForObject("SELECT EXISTS(SELECT 1 FROM lessons WHERE id=?)",Boolean.class,id)))throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Lesson not found");}
 public record Progress(@NotNull @Min(0) @Max(100) Integer completionPercent){}
 @Transactional @PutMapping("/lessons/{id}/progress") Map<String,Object> progress(@PathVariable UUID id,@AuthenticationPrincipal Profile u,@Valid @RequestBody Progress request){
  requireLesson(id);
  int value=db.queryForObject("""
   INSERT INTO lesson_progress(user_id,lesson_id,completion_percent) VALUES(?,?,?)
   ON CONFLICT(user_id,lesson_id) DO UPDATE SET completion_percent=greatest(lesson_progress.completion_percent,excluded.completion_percent),updated_at=now()
   RETURNING completion_percent
   """,Integer.class,u.id(),id,request.completionPercent());
  StudyService.record(db,u.id());
  if(request.completionPercent()<100)db.update("INSERT INTO learning_events(user_id,event,lesson_id) VALUES(?,'open',?)",u.id(),id);
  if(value==100){
   reward(u.id(),"lesson:"+id,20);
   if(request.completionPercent()==100)db.update("INSERT INTO learning_events(user_id,event,lesson_id) VALUES(?,'complete',?)",u.id(),id);
  }
  return Map.of("completionPercent",value);
 }
 private void reward(UUID uid,String event,int points){db.update("INSERT INTO xp_ledger(user_id,event_key,points) VALUES(?,?,?) ON CONFLICT DO NOTHING",uid,event,points);}
 public record Note(@NotNull @Size(max=8000) String note,@NotNull Boolean bookmarked){}
 @PutMapping("/lessons/{id}/note") Map<String,Boolean> note(@PathVariable UUID id,@AuthenticationPrincipal Profile u,@Valid @RequestBody Note n){
  requireLesson(id);db.update("""
    INSERT INTO lesson_notes(user_id,lesson_id,note,bookmarked) VALUES(?,?,?,?)
    ON CONFLICT(user_id,lesson_id) DO UPDATE SET note=excluded.note,bookmarked=excluded.bookmarked
    """,u.id(),id,n.note(),n.bookmarked());return Map.of("ok",true);
 }
 @GetMapping("/lessons/{id}/quiz") public List<Map<String,Object>> quiz(@PathVariable UUID id){
  requireLesson(id);return db.queryForList("SELECT id,prompt,option_a AS \"optionA\",option_b AS \"optionB\",option_c AS \"optionC\",option_d AS \"optionD\" FROM questions WHERE lesson_id=? ORDER BY sort_order",id);
 }
 public record Attempt(@NotNull @Size(min=1,max=50) List<@NotNull @Min(0) @Max(3) Integer> answers){}
 @Transactional @PostMapping("/lessons/{id}/quiz") public Map<String,Object> submit(@PathVariable UUID id,@AuthenticationPrincipal Profile u,@Valid @RequestBody Attempt a){
  requireLesson(id);var rows=db.queryForList("SELECT id,prompt,correct_option,explanation FROM questions WHERE lesson_id=? ORDER BY sort_order",id);
  List<Integer> correct=rows.stream().map(r->((Number)r.get("correct_option")).intValue()).toList();
  int score;try{score=QuizGrader.score(correct,a.answers());}catch(IllegalArgumentException e){throw new ResponseStatusException(HttpStatus.BAD_REQUEST,e.getMessage());}
  db.update("INSERT INTO quiz_attempts(id,user_id,lesson_id,score) VALUES(?,?,?,?)",UUID.randomUUID(),u.id(),id,score);
  for(int i=0;i<rows.size();i++)if(!correct.get(i).equals(a.answers().get(i)))db.update("""
   INSERT INTO review_queue(user_id,question_id) VALUES(?,?)
   ON CONFLICT(user_id,question_id) DO UPDATE SET stage=0,due_at=now()+interval '1 day',mistakes=review_queue.mistakes+1
   """,u.id(),rows.get(i).get("id"));
  StudyService.record(db,u.id());
  db.update("INSERT INTO learning_events(user_id,event,lesson_id) VALUES(?,'quiz',?)",u.id(),id);
  if(score>=80)reward(u.id(),"quiz:"+id,30);
  return Map.of("score",score,"feedback",rows.stream().map(r->Map.of("correctOption",r.get("correct_option"),"explanation",r.get("explanation"))).toList());
 }
 @GetMapping("/dashboard") Map<String,Object> dashboard(@AuthenticationPrincipal Profile u){
  var summary=db.queryForMap("""
   SELECT (SELECT count(*) FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.status='PUBLISHED')::int AS total,
    (SELECT count(*) FROM lesson_progress p JOIN lessons l ON l.id=p.lesson_id JOIN modules m ON m.id=l.module_id WHERE user_id=? AND completion_percent=100 AND m.status='PUBLISHED')::int AS completed,
    (SELECT coalesce(sum(points),0) FROM xp_ledger WHERE user_id=?)::int AS xp,
    (SELECT count(*) FROM quiz_attempts WHERE user_id=?)::int AS attempts,
    (SELECT round(avg(score)) FROM (SELECT max(score) score FROM quiz_attempts WHERE user_id=? GROUP BY lesson_id) a)::int AS mastery
   """,u.id(),u.id(),u.id(),u.id());
  var results=new LinkedHashMap<String,Object>(summary);
  results.put("activity",db.queryForList("""
   SELECT d::date::text AS day,coalesce(sum(x.points),0)::int AS points
   FROM generate_series(current_date-6,current_date,interval '1 day') d
   LEFT JOIN xp_ledger x ON x.user_id=? AND x.created_at::date=d::date GROUP BY d ORDER BY d
   """,u.id()));
  results.put("bookmarks",db.queryForList("SELECT l.slug,l.title FROM lesson_notes n JOIN lessons l ON l.id=n.lesson_id WHERE n.user_id=? AND n.bookmarked ORDER BY l.title",u.id()));
  results.put("recent",db.queryForList("SELECT l.slug,l.title,m.slug AS module FROM lesson_progress p JOIN lessons l ON l.id=p.lesson_id JOIN modules m ON m.id=l.module_id WHERE p.user_id=? ORDER BY p.updated_at DESC LIMIT 1",u.id()));
  results.put("next",db.queryForList("""
   SELECT l.slug,l.title,m.slug AS module FROM lessons l JOIN modules m ON m.id=l.module_id
   LEFT JOIN lesson_progress p ON p.lesson_id=l.id AND p.user_id=?
   WHERE m.status='PUBLISHED' AND coalesce(p.completion_percent,0)<100
   ORDER BY CASE WHEN p.completion_percent>0 THEN 0 ELSE 1 END,p.updated_at DESC NULLS LAST,m.sort_order,l.sort_order LIMIT 1
   """,u.id()));
  results.putAll(StudyService.summary(db,u.id()));
  results.put("attemptHistory",db.queryForList("SELECT l.title,q.score,q.submitted_at::text AS submitted FROM quiz_attempts q JOIN lessons l ON l.id=q.lesson_id WHERE q.user_id=? ORDER BY q.submitted_at DESC LIMIT 20",u.id()));
  return results;
 }
}
