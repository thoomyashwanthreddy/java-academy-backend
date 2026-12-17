package com.academy.learning;
import com.academy.auth.AuthService.Profile;
import com.academy.common.UsageLimits;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.util.*;
@RestController @RequestMapping("/api/v1/community")
public class CommunityController {
 private final JdbcTemplate db;private final UsageLimits limits;
 public CommunityController(JdbcTemplate db,UsageLimits limits){this.db=db;this.limits=limits;}
 @GetMapping("/{lesson}") List<Map<String,Object>> list(@AuthenticationPrincipal Profile u,@PathVariable UUID lesson){
  return db.queryForList("""
   SELECT p.id,p.body,p.status,p.created_at::text AS created,u.display_name AS author,p.user_id=? AS mine FROM community_posts p JOIN users u ON u.id=p.user_id
   WHERE lesson_id=? AND (p.status='VISIBLE' OR p.user_id=?) ORDER BY p.created_at DESC LIMIT 50
   """,u.id(),lesson,u.id());
 }
 record Post(@NotBlank @Size(max=2000) String body){}
 @PostMapping("/{lesson}") Map<String,String> post(@AuthenticationPrincipal Profile u,@PathVariable UUID lesson,@Valid @RequestBody Post p){
  if(!Boolean.TRUE.equals(db.queryForObject("SELECT EXISTS(SELECT 1 FROM lessons WHERE id=?)",Boolean.class,lesson)))throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Lesson not found");
  limits.consume(u.id(),"community",1,10);UUID id=UUID.randomUUID();db.update("INSERT INTO community_posts(id,user_id,lesson_id,body) VALUES(?,?,?,?)",id,u.id(),lesson,p.body().trim());return Map.of("id",id.toString(),"status","PENDING");
 }
 @DeleteMapping("/posts/{id}") Map<String,Boolean> delete(@AuthenticationPrincipal Profile u,@PathVariable UUID id){
  if(db.update("DELETE FROM community_posts WHERE id=? AND user_id=?",id,u.id())==0)throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Post not found.");return Map.of("ok",true);
 }
 record Report(@NotBlank @Size(max=250) String reason){}
 @PostMapping("/posts/{id}/report") Map<String,Boolean> report(@AuthenticationPrincipal Profile u,@PathVariable UUID id,@Valid @RequestBody Report r){
  limits.consume(u.id(),"reports",1,10);
  if(!Boolean.TRUE.equals(db.queryForObject("SELECT EXISTS(SELECT 1 FROM community_posts WHERE id=? AND status='VISIBLE')",Boolean.class,id)))throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Post not found.");
  db.update("INSERT INTO community_reports(user_id,post_id,reason) VALUES(?,?,?) ON CONFLICT DO NOTHING",u.id(),id,r.reason());return Map.of("ok",true);
 }
}
