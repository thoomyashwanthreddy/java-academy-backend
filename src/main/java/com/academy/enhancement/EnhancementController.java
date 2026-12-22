package com.academy.enhancement;

import com.academy.auth.AuthService.Profile;
import com.academy.common.UsageLimits;
import com.academy.editorial.EditorialPolicy;
import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import java.util.*;

@RestController @RequestMapping("/api/v1")
public class EnhancementController {
 private final JdbcTemplate db;
 private final FreshnessService fresh;
 private final UsageLimits limits;
 private final String reviewerId;
 private static final Map<String,Set<String>> CHECKPOINTS=Map.of(
  "inventory-api",Set.of("run","contract","replay","race","diagnose"),
  "expense-ledger",Set.of("run","money","roundtrip","invalid","extend"),
  "order-platform",Set.of("run","contract","migration","race","deploy"),
  "traffic-gate",Set.of("run","contract","race","metrics","extend"));
 public EnhancementController(JdbcTemplate db,FreshnessService fresh,UsageLimits limits,@Value("${academy.editorial-reviewer-id:}")String reviewerId){this.db=db;this.fresh=fresh;this.limits=limits;this.reviewerId=reviewerId;}
 private void reviewer(Profile p){if(p==null||!EditorialPolicy.reviewer(reviewerId,p.id()))throw new ResponseStatusException(HttpStatus.FORBIDDEN,"Reviewer access required");}
 private <T> ResponseEntity<T> privateResponse(T value){return ResponseEntity.ok().cacheControl(CacheControl.noStore()).body(value);}
 public record Feedback(@NotBlank @Pattern(regexp="CONTENT|PROJECT|PRACTICE|ACCESSIBILITY|BUG|IDEA") String category,
  @NotBlank @Size(max=160) String context,@NotNull @Min(1) @Max(5) Integer rating,@NotBlank @Size(min=10,max=2000) String detail){}
 @PostMapping("/feedback") public Map<String,Object> submit(@AuthenticationPrincipal Profile p,@Valid @RequestBody Feedback f){
  if(f.detail().strip().length()<10)throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Please describe the issue or idea.");
  limits.consume(p.id(),"feedback",1,5);UUID id=UUID.randomUUID();
  db.update("INSERT INTO developer_feedback(id,user_id,category,context,rating,detail) VALUES(?,?,?,?,?,?)",id,p.id(),f.category(),f.context().strip(),f.rating(),f.detail().strip());
  return Map.of("id",id,"status","NEW");
 }
 @GetMapping("/feedback") public ResponseEntity<List<Map<String,Object>>> mine(@AuthenticationPrincipal Profile p){
  return privateResponse(db.queryForList("SELECT id,category,context,rating,detail,status,reviewer_reply AS reply,created_at AS \"createdAt\" FROM developer_feedback WHERE user_id=? ORDER BY created_at DESC LIMIT 100",p.id()));
 }
 @DeleteMapping("/feedback/{id}") public Map<String,Boolean> delete(@AuthenticationPrincipal Profile p,@PathVariable UUID id){
  if(db.update("DELETE FROM developer_feedback WHERE id=? AND user_id=?",id,p.id())!=1)throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Feedback not found");
  return Map.of("ok",true);
 }
 @GetMapping("/editorial/feedback") public ResponseEntity<List<Map<String,Object>>> feedbackQueue(@AuthenticationPrincipal Profile p){
  reviewer(p);return privateResponse(db.queryForList("SELECT id,category,context,rating,detail,status,reviewer_reply AS reply,revision,created_at AS \"createdAt\" FROM developer_feedback ORDER BY CASE WHEN status='NEW' THEN 0 WHEN status='PLANNED' THEN 1 ELSE 2 END,created_at DESC LIMIT 100"));
 }
 public record FeedbackDecision(@NotNull @Min(1) Integer revision,@NotBlank @Pattern(regexp="REVIEWED|PLANNED|RESOLVED")String status,@Size(max=1500) String reply){}
 @PutMapping("/editorial/feedback/{id}") public Map<String,Boolean> reviewFeedback(@AuthenticationPrincipal Profile p,@PathVariable UUID id,@Valid @RequestBody FeedbackDecision d){
  reviewer(p);limits.auth("review-feedback:"+p.id(),30);
  if(db.update("UPDATE developer_feedback SET status=?,reviewer_reply=?,reviewed_at=now(),revision=revision+1 WHERE id=? AND revision=?",d.status(),Objects.toString(d.reply(),"").strip(),id,d.revision())!=1)throw new ResponseStatusException(HttpStatus.CONFLICT,"Feedback changed; reload");
  return Map.of("ok",true);
 }
 @GetMapping("/capstones/progress") public ResponseEntity<List<Map<String,Object>>> progress(@AuthenticationPrincipal Profile p){
  return privateResponse(db.queryForList("SELECT project_key AS project,checkpoint,checked_at AS \"checkedAt\" FROM capstone_checkpoint WHERE user_id=? ORDER BY checked_at DESC",p.id()));
 }
 public record Check(@NotNull Boolean completed){}
 @PutMapping("/capstones/{project}/{step}") public Map<String,Boolean> checkpoint(@AuthenticationPrincipal Profile p,@PathVariable String project,@PathVariable String step,@Valid @RequestBody Check c){
  if(!CHECKPOINTS.getOrDefault(project,Set.of()).contains(step))throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Unknown checkpoint");
  limits.consume(p.id(),"capstone",1,100);
  if(c.completed())db.update("INSERT INTO capstone_checkpoint(user_id,project_key,checkpoint) VALUES(?,?,?) ON CONFLICT DO NOTHING",p.id(),project,step);
  else db.update("DELETE FROM capstone_checkpoint WHERE user_id=? AND project_key=? AND checkpoint=?",p.id(),project,step);
  return Map.of("ok",true);
 }
 @GetMapping("/public/lesson-updates/{slug}") public ResponseEntity<List<Map<String,Object>>> lessonUpdates(@PathVariable String slug){
  if(!slug.matches("[a-z0-9-]{1,120}"))throw new ResponseStatusException(HttpStatus.NOT_FOUND);
  return ResponseEntity.ok().cacheControl(CacheControl.noStore()).body(fresh.published(slug));
 }
 @GetMapping("/editorial/curriculum") public ResponseEntity<List<Map<String,Object>>> curriculum(@AuthenticationPrincipal Profile p){reviewer(p);return privateResponse(fresh.queue());}
 @PostMapping("/editorial/curriculum/collect") public Map<String,Integer> collect(@AuthenticationPrincipal Profile p){reviewer(p);limits.auth("curriculum:"+p.id(),12);return Map.of("created",fresh.collect());}
 public record CurriculumDecision(@NotNull @Min(1) Integer revision,@NotBlank @Pattern(regexp="PUBLISH|SAVE|REJECT|CORRECT|RETRACT")String decision,@Size(max=6000)String body){}
 @PutMapping("/editorial/curriculum/{id}") public Map<String,Object> review(@AuthenticationPrincipal Profile p,@PathVariable long id,@Valid @RequestBody CurriculumDecision d){
  reviewer(p);limits.auth("curriculum:"+p.id(),30);return fresh.decide(id,d.revision(),d.decision(),d.body(),p.id());
 }
 @GetMapping("/editorial/curriculum/{id}/history") public ResponseEntity<List<Map<String,Object>>> history(@AuthenticationPrincipal Profile p,@PathVariable long id){reviewer(p);return privateResponse(fresh.history(id));}
}
