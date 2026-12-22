package com.academy.auth;
import com.academy.auth.AuthService.Profile;
import com.academy.common.UsageLimits;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.time.ZoneId;
import java.util.*;
@RestController @RequestMapping("/api/v1/account")
public class AccountController {
 private final JdbcTemplate db; private final AuthService auth;private final UsageLimits limits;
 public AccountController(JdbcTemplate db,AuthService auth,UsageLimits limits){this.db=db;this.auth=auth;this.limits=limits;}
 @GetMapping Map<String,Object> settings(@AuthenticationPrincipal Profile u){
  return db.queryForMap("""
   SELECT id,email,display_name AS "displayName",level,daily_goal AS "dailyGoal",theme,learning_goal AS "learningGoal",timezone,
   portfolio_public AS "portfolioPublic",portfolio_slug AS "portfolioSlug",
   (SELECT count(*) FROM sessions WHERE user_id=users.id AND expires_at>now())::int AS "activeSessions" FROM users WHERE id=?
   """,u.id());
 }
 record Update(@NotBlank @Size(max=100) String displayName,@NotBlank @Email @Size(max=254) String email,
  @NotBlank String level,@NotNull @Min(10) @Max(500) Integer dailyGoal,@NotBlank String theme,
  @NotBlank String learningGoal,@NotBlank @Size(max=64) String timezone,@NotNull Boolean portfolioPublic,@Size(max=72) String currentPassword){}
 @Transactional @PutMapping Map<String,Object> update(@AuthenticationPrincipal Profile u,@Valid @RequestBody Update p){
  if(!Set.of("BEGINNER","EXPERIENCED").contains(p.level())||!Set.of("dark","light","system").contains(p.theme())||!Set.of("BACKEND","INTERVIEW","FOUNDATIONS").contains(p.learningGoal()))
   throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid preference.");
  if(!ZoneId.getAvailableZoneIds().contains(p.timezone())&&!p.timezone().equals("UTC"))throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Choose a valid IANA timezone.");
  String email=p.email().trim().toLowerCase(Locale.ROOT);
  db.queryForObject("SELECT id FROM users WHERE id=? FOR UPDATE",UUID.class,u.id());
  if(!email.equals(db.queryForObject("SELECT email FROM users WHERE id=?",String.class,u.id())))throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Email changes require a verified identity migration; keep your existing email.");
  try{db.update("UPDATE users SET display_name=?,email=?,level=?,daily_goal=?,theme=?,learning_goal=?,timezone=?,portfolio_public=? WHERE id=?",
    p.displayName().trim(),email,p.level(),p.dailyGoal(),p.theme(),p.learningGoal(),p.timezone(),p.portfolioPublic(),u.id());}
  catch(DuplicateKeyException e){throw new ResponseStatusException(HttpStatus.CONFLICT,"Email already registered.");}
  return settings(u);
 }
 record Password(@NotBlank @Size(max=72) String currentPassword,@NotBlank @Size(min=10,max=72) String newPassword){}
 @PostMapping("/password") Map<String,Boolean> password(@AuthenticationPrincipal Profile u,@Valid @RequestBody Password p){
  limits.auth("sensitive:"+u.id(),10);auth.changePassword(u.id(),p.currentPassword(),p.newPassword());return Map.of("ok",true);
 }
 @PostMapping("/logout-all") Map<String,Boolean> logoutAll(@AuthenticationPrincipal Profile u){auth.logoutAll(u.id());return Map.of("ok",true);}
 @GetMapping("/export") Map<String,Object> export(@AuthenticationPrincipal Profile u){
  return Map.ofEntries(Map.entry("profile",settings(u)),Map.entry("notes",notes(u)),Map.entry("progress",db.queryForList("SELECT lesson_id,completion_percent,updated_at FROM lesson_progress WHERE user_id=?",u.id())),
   Map.entry("quizzes",db.queryForList("SELECT lesson_id,score,submitted_at FROM quiz_attempts WHERE user_id=?",u.id())),
   Map.entry("tutor",db.queryForList("SELECT lesson_id,role,content,created_at FROM tutor_messages WHERE user_id=?",u.id())),
   Map.entry("exercises",db.queryForList("SELECT exercise_id,passed,total,created_at FROM exercise_attempts WHERE user_id=?",u.id())),
   Map.entry("interviews",db.queryForList("SELECT lesson_id,rating,elapsed_seconds,created_at FROM interview_attempts WHERE user_id=?",u.id())),
   Map.entry("community",db.queryForList("SELECT lesson_id,body,status,created_at FROM community_posts WHERE user_id=?",u.id())),
   Map.entry("labs",db.queryForList("SELECT lab_id,task_index FROM lab_checks WHERE user_id=?",u.id())),
   Map.entry("notebook",db.queryForList("SELECT title,body,updated_at FROM developer_notebook WHERE user_id=?",u.id())),
   Map.entry("challengeAttempts",db.queryForList("SELECT problem_id,source,passed,total,created_at FROM coding_attempts WHERE user_id=?",u.id())),
   Map.entry("workspaceState",db.queryForList("SELECT state_key,payload::text AS payload,updated_at FROM academy_workspace_state WHERE user_id=?",u.id())),Map.entry("linkedIdentities",db.queryForList("SELECT provider,created_at FROM academy_identity WHERE user_id=?",u.id())),Map.entry("feedPosts",db.queryForList("SELECT title,body,category,status,created_at FROM community_feed_posts WHERE user_id=?",u.id())),Map.entry("developerFeedback",db.queryForList("SELECT category,context,rating,detail,status,reviewer_reply,created_at FROM developer_feedback WHERE user_id=?",u.id())),Map.entry("capstoneCheckpoints",db.queryForList("SELECT project_key,checkpoint,checked_at FROM capstone_checkpoint WHERE user_id=?",u.id())));
 }
 @GetMapping("/notes") List<Map<String,Object>> notes(@AuthenticationPrincipal Profile u){
  return db.queryForList("SELECT l.slug,n.note,n.bookmarked FROM lesson_notes n JOIN lessons l ON l.id=n.lesson_id WHERE n.user_id=? ORDER BY l.slug",u.id());
 }
 record ImportedNote(@NotBlank @Size(max=120) String slug,@NotNull @Size(max=8000) String note,@NotNull Boolean bookmarked){}
 record Import(@NotNull @Size(max=200) List<@NotNull @Valid ImportedNote> notes){}
 @Transactional @PostMapping("/notes/import") Map<String,Integer> importNotes(@AuthenticationPrincipal Profile u,@Valid @RequestBody Import data){
  int count=0;for(var n:data.notes())count+=db.update("""
    INSERT INTO lesson_notes(user_id,lesson_id,note,bookmarked)
    SELECT ?,id,?,? FROM lessons WHERE slug=? ON CONFLICT(user_id,lesson_id) DO NOTHING
    """,u.id(),n.note(),n.bookmarked(),n.slug());
  return Map.of("imported",count,"skipped",data.notes().size()-count);
 }
 record Delete(@NotBlank @Size(max=72) String password,@NotBlank String confirmation){}
 @Transactional @PostMapping("/delete") Map<String,Boolean> delete(@AuthenticationPrincipal Profile u,@Valid @RequestBody Delete d){
  if(!"DELETE".equals(d.confirmation()))throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Type DELETE to confirm.");
  db.queryForObject("SELECT id FROM users WHERE id=? FOR UPDATE",UUID.class,u.id());auth.verifyPassword(u.id(),d.password());db.update("DELETE FROM users WHERE id=?",u.id());return Map.of("ok",true);
 }
}
