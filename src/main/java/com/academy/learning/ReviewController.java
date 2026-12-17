package com.academy.learning;
import com.academy.auth.AuthService.Profile;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.transaction.annotation.Transactional;
import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.util.*;
@RestController @RequestMapping("/api/v1/learning/reviews")
public class ReviewController {
 private final JdbcTemplate db;
 public ReviewController(JdbcTemplate db){this.db=db;}
 @GetMapping List<Map<String,Object>> due(@AuthenticationPrincipal Profile u){
  return db.queryForList("""
    SELECT q.id,q.prompt,q.option_a AS "optionA",q.option_b AS "optionB",q.option_c AS "optionC",q.option_d AS "optionD",l.title,l.slug
    FROM review_queue r JOIN questions q ON q.id=r.question_id JOIN lessons l ON l.id=q.lesson_id WHERE r.user_id=? AND r.stage<3 AND r.due_at<=now()
    ORDER BY r.due_at LIMIT 50
    """,u.id());
 }
 record Answer(@NotNull @Min(0) @Max(3) Integer option){}
 @Transactional @PostMapping("/{id}") Map<String,Object> answer(@AuthenticationPrincipal Profile u,@PathVariable UUID id,@Valid @RequestBody Answer a){
  var rows=db.queryForList("""
   SELECT r.stage,q.correct_option,q.explanation FROM review_queue r JOIN questions q ON q.id=r.question_id
   WHERE r.user_id=? AND r.question_id=? AND r.stage<3 AND r.due_at<=now() FOR UPDATE OF r
   """,u.id(),id);
  if(rows.isEmpty())throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Review is not due.");
  var r=rows.getFirst();boolean correct=a.option().equals(r.get("correct_option"));int stage=correct?((Number)r.get("stage")).intValue()+1:0;
  int days=correct?StudyService.intervalDays(stage):1;
  db.update("UPDATE review_queue SET stage=?,due_at=now()+(? * interval '1 day'),mistakes=mistakes+? WHERE user_id=? AND question_id=?",stage,days,correct?0:1,u.id(),id);
  StudyService.record(db,u.id());
  return Map.of("correct",correct,"correctOption",r.get("correct_option"),"explanation",r.get("explanation"),"completed",stage==3,"nextInDays",days);
 }
}
