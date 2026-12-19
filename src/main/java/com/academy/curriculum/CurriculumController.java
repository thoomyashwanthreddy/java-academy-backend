package com.academy.curriculum;
import com.academy.auth.AuthService.Profile;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;
import java.util.*;
@RestController @RequestMapping("/api/v1")
public class CurriculumController {
 private final ModuleRepository modules; private final JdbcTemplate db;
 public CurriculumController(ModuleRepository modules,JdbcTemplate db){this.modules=modules;this.db=db;}
 @GetMapping("/editions") List<Map<String,Object>> editions(){
  return db.queryForList("SELECT e.version,e.title,e.status,e.summary,count(el.lesson_id) FILTER(WHERE e.status='AVAILABLE')::int AS \"lessonCount\" FROM java_editions e LEFT JOIN edition_lessons_v52 el ON el.version=e.version GROUP BY e.version ORDER BY e.version");
 }
 private void requireEdition(int version){
  if(db.queryForObject("SELECT count(*) FROM java_editions WHERE version=? AND status='AVAILABLE'",Integer.class,version)==0)
   throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Curriculum edition not published");
 }
 @GetMapping("/modules") List<Map<String,Object>> modules(@AuthenticationPrincipal Profile user,@RequestParam(defaultValue="21") int edition){
  requireEdition(edition);
  return db.queryForList("""
   SELECT m.id,m.slug,m.title,m.description,m.sort_order AS "sortOrder",m.level,m.accent,m.status,m.prerequisites,coalesce(sum(l.estimated_minutes),0)::int AS "estimatedMinutes",
   count(l.id)::int AS "lessonCount",count(l.id) FILTER(WHERE p.completion_percent=100)::int AS "completedLessons",
   coalesce(round(100.0*count(l.id) FILTER(WHERE p.completion_percent=100)/nullif(count(l.id),0)),0)::int AS "completionPercent"
   FROM modules m LEFT JOIN lessons l ON l.module_id=m.id AND EXISTS(SELECT 1 FROM edition_lessons_v52 el WHERE el.lesson_id=l.id AND el.version=?) LEFT JOIN lesson_progress p ON p.lesson_id=l.id AND p.user_id=?
   GROUP BY m.id ORDER BY m.sort_order
   """,edition,user==null?null:user.id());
 }
 private static final String SUMMARY="""
   l.id,l.slug,l.title,l.summary,l.difficulty,l.estimated_minutes AS "estimatedMinutes",l.lesson_group AS "lessonGroup",
   coalesce(p.completion_percent,0) AS "completionPercent",coalesce(n.bookmarked,false) AS bookmarked, (SELECT interview_priority FROM lesson_catalog_metadata WHERE lesson_id=l.id) AS "interviewPriority", (SELECT min_version FROM lesson_catalog_metadata WHERE lesson_id=l.id) AS "minVersion", (SELECT feature_status FROM lesson_catalog_metadata WHERE lesson_id=l.id) AS "featureStatus", (SELECT source_url FROM lesson_catalog_metadata WHERE lesson_id=l.id) AS "sourceUrl",
   (SELECT max(q.score) FROM quiz_attempts q WHERE q.user_id=p_user.id AND q.lesson_id=l.id) AS mastery
   """;
 private static final String JOIN="""
   FROM lessons l CROSS JOIN (SELECT CAST(? AS uuid) AS id) p_user
   LEFT JOIN lesson_progress p ON p.lesson_id=l.id AND p.user_id=p_user.id
   LEFT JOIN lesson_notes n ON n.lesson_id=l.id AND n.user_id=p_user.id
   """;
 @GetMapping("/modules/{slug}/lessons") List<Map<String,Object>> lessons(@PathVariable String slug,@AuthenticationPrincipal Profile u,@RequestParam(defaultValue="21") int edition){
  requireEdition(edition);
  UUID id=modules.findBySlug(slug).orElseThrow(()->new ResponseStatusException(HttpStatus.NOT_FOUND,"Module not found")).getId();
  return db.queryForList("SELECT "+SUMMARY+JOIN+" WHERE l.module_id=? AND EXISTS(SELECT 1 FROM edition_lessons_v52 el WHERE el.lesson_id=l.id AND el.version=?) ORDER BY l.sort_order",u==null?null:u.id(),id,edition);
 }
 @GetMapping("/lessons/{slug}") Map<String,Object> lesson(@PathVariable String slug,@AuthenticationPrincipal Profile u,@RequestParam(defaultValue="21") int edition){
  requireEdition(edition);
  var rows=db.queryForList("SELECT "+SUMMARY+"""
   ,l.module_id AS "moduleId",(SELECT slug FROM modules WHERE id=l.module_id) AS "moduleSlug",l.content_markdown AS "contentMarkdown",l.advanced,l.code_example AS "codeExample",
   l.expected_output AS "expectedOutput",l.practice,l.interview_question AS "interviewQuestion",l.interview_answer AS "interviewAnswer",
   l.visualizer,l.diagram::text AS "diagramJson",coalesce(n.note,'') AS note, CASE WHEN l.slug LIKE 'java27-%' THEN 27 WHEN l.slug LIKE 'java25-%' THEN 25 WHEN l.slug LIKE 'java17-%' THEN 17 WHEN l.slug LIKE 'java11-%' THEN 11 ELSE 21 END AS "exampleVersion"
   """+JOIN+" WHERE l.slug=? AND EXISTS(SELECT 1 FROM edition_lessons_v52 el WHERE el.lesson_id=l.id AND el.version=?)",u==null?null:u.id(),slug,edition);
  if(rows.isEmpty())throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Lesson not found");
  return rows.getFirst();
 }
 @GetMapping("/interview") List<Map<String,Object>> interview(){
  return db.queryForList(""" 
   SELECT l.slug,l.title,m.title AS module,l.difficulty,l.interview_question AS question,l.interview_answer AS answer,l.id AS "lessonId",CASE l.difficulty WHEN 'BEGINNER' THEN 'JUNIOR' WHEN 'INTERMEDIATE' THEN 'MID' ELSE 'SENIOR' END AS seniority
   FROM lessons l JOIN modules m ON m.id=l.module_id WHERE EXISTS (SELECT 1 FROM edition_lessons_v52 el JOIN java_editions e ON e.version=el.version WHERE el.lesson_id=l.id AND e.status='AVAILABLE') ORDER BY m.sort_order,l.sort_order
   """);
 }
}
