package com.academy.learning;

import com.academy.auth.AuthService.Profile;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.http.CacheControl;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import java.util.*;

/** Evidence, not a speculative skill rating. All records are scoped to the authenticated learner. */
@RestController
@RequestMapping("/api/v1/learning/insights")
public class LearningInsightsController {
 private final JdbcTemplate db;
 public LearningInsightsController(JdbcTemplate db){this.db=db;}
 @GetMapping
 public ResponseEntity<Map<String,Object>> insights(@AuthenticationPrincipal Profile u){
  UUID user=u.id();
  var topics=db.queryForList("""
    WITH released AS (
     SELECT DISTINCT l.id,l.slug,l.title,m.slug AS module FROM lessons l JOIN modules m ON m.id=l.module_id
      JOIN edition_lessons_v52 e ON e.lesson_id=l.id JOIN java_editions j ON j.version=e.version WHERE j.status='AVAILABLE'
    ), latest AS (
     SELECT DISTINCT ON (lesson_id) lesson_id,score,submitted_at
      FROM quiz_attempts WHERE user_id=? ORDER BY lesson_id,submitted_at DESC,id DESC
    ), due AS (
     SELECT q.lesson_id,count(*)::int AS due FROM review_queue r JOIN questions q ON q.id=r.question_id
      WHERE r.user_id=? AND r.stage<3 AND r.due_at<=now() GROUP BY q.lesson_id
    )
    SELECT l.slug,l.title,l.module,coalesce(p.completion_percent,0)=100 AS completed,
      latest.score AS "latestScore",coalesce(due.due,0) AS due,latest.submitted_at AS "assessedAt"
    FROM released l LEFT JOIN lesson_progress p ON p.lesson_id=l.id AND p.user_id=?
    LEFT JOIN latest ON latest.lesson_id=l.id LEFT JOIN due ON due.lesson_id=l.id
    ORDER BY l.module,l.title
   """,user,user,user);
  var coding=db.queryForMap("""
    SELECT count(DISTINCT problem_id)::int AS attempted,
     (count(DISTINCT problem_id) FILTER (WHERE total>0 AND passed=total))::int AS solved
     FROM coding_attempts WHERE user_id=?
   """,user);
  var result=new LinkedHashMap<String,Object>();result.put("topics",topics);result.put("coding",coding);
  return ResponseEntity.ok().cacheControl(CacheControl.noStore()).body(result);
 }
}
