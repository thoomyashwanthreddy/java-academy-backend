package com.academy.v6;

import com.academy.auth.AuthService.Profile;
import com.academy.common.UsageLimits;
import org.springframework.core.io.ClassPathResource;
import org.springframework.http.*;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.json.JsonMapper;
import java.io.IOException;
import java.util.*;

@RestController
@RequestMapping("/api/v1/academy/v6")
public class WorkspaceController {
 private final JdbcTemplate db;
 private final UsageLimits limits;
 private final JsonMapper json = JsonMapper.builder().build();
 private static final Set<String> KEYS=Set.of("completed","v54-bookmarks","v54-goal","v54-prefs","v54-last","v54-activity","v54-projects","v54-reviewed","v54-evidence","v61-drafts","reviewDone","narrationMuted","narrationVolume","narrationRate","theme");
 public WorkspaceController(JdbcTemplate db, UsageLimits limits){this.db=db;this.limits=limits;}
 @GetMapping("/content")
 ResponseEntity<org.springframework.core.io.Resource> content(){
  return ResponseEntity.ok().cacheControl(CacheControl.noStore()).contentType(MediaType.APPLICATION_JSON)
   .body(new ClassPathResource("academy/v6-content.json"));
 }
 @GetMapping("/state")
 Map<String,Object> state(@AuthenticationPrincipal Profile u){
  Map<String,Object> out=new LinkedHashMap<>();
  for(var row:db.queryForList("SELECT state_key,payload::text AS payload FROM academy_workspace_state WHERE user_id=?",u.id()))
   out.put((String)row.get("state_key"),json.readTree((String)row.get("payload")));
  var existing=new LinkedHashSet<String>(strings(out.get("completed")).stream().filter(k->k.startsWith("foundation:")||k.startsWith("dsa:")||k.startsWith("lld:")).toList());
  existing.addAll(db.queryForList("SELECT l.slug FROM lesson_progress p JOIN lessons l ON l.id=p.lesson_id WHERE p.user_id=? AND p.completion_percent=100",String.class,u.id()));
  out.put("completed",existing);
  var marks=new LinkedHashSet<String>(strings(out.get("v54-bookmarks")));
  var canonical=db.queryForList("SELECT l.slug,coalesce(m.min_version,8) AS version FROM lesson_notes n JOIN lessons l ON l.id=n.lesson_id LEFT JOIN lesson_catalog_metadata m ON m.lesson_id=l.id WHERE n.user_id=? AND n.bookmarked",u.id());
  // Canonical bookmark status comes from the original DB tables; retain all non-lesson marks.
  marks.removeIf(r->r.startsWith("lesson/") && canonical.stream().noneMatch(x->r.endsWith("/"+x.get("slug"))));
  for(var r:canonical) if(marks.stream().noneMatch(x->x.startsWith("lesson/")&&x.endsWith("/"+r.get("slug"))))marks.add("lesson/"+Math.max(21,((Number)r.get("version")).intValue())+"/"+r.get("slug"));
  out.put("v54-bookmarks",marks);
  return out;
 }
 private List<String> strings(Object x){
  if(!(x instanceof JsonNode n)||!n.isArray())return List.of();
  var list=new ArrayList<String>();for(JsonNode item:n)if(item.isString())list.add(item.asString());return list;
 }
 @PutMapping("/state/{key}") @Transactional
 Map<String,Boolean> put(@AuthenticationPrincipal Profile u,@PathVariable String key,@RequestBody String body){
  if(!KEYS.contains(key)||body.length()>100_000)throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid workspace state");
  JsonNode node;try{node=json.readTree(body);}catch(Exception e){throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid JSON");}
  if(node==null||node.isNull())throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Missing workspace state");
  if(key.equals("v61-drafts")){
   if(!node.isObject()||node.size()>8)throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"At most eight saved drafts");
   for(JsonNode value:node)if(!value.isString()||value.asString().length()>8000)
    throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid saved draft");
  }
  limits.consume(u.id(),"workspace",1,3000);
  db.update("INSERT INTO academy_workspace_state(user_id,state_key,payload) VALUES(?,?,CAST(? AS jsonb)) ON CONFLICT(user_id,state_key) DO UPDATE SET payload=excluded.payload,updated_at=now()",u.id(),key,body);
  return Map.of("ok",true);
 }
 record LessonAction(String slug,Boolean bookmarked){}
 @PutMapping("/lesson/bookmark") @Transactional
 Map<String,Boolean> bookmark(@AuthenticationPrincipal Profile u,@RequestBody LessonAction r){
  if(r.slug()==null||r.slug().length()>120||r.bookmarked()==null)throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid bookmark");
  int n=db.update("""
  INSERT INTO lesson_notes(user_id,lesson_id,note,bookmarked)
  SELECT ?,id,'',? FROM lessons WHERE slug=?
  ON CONFLICT(user_id,lesson_id) DO UPDATE SET bookmarked=excluded.bookmarked
  """,u.id(),r.bookmarked(),r.slug());
  if(n==0)throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Lesson not found");
  return Map.of("ok",true);
 }
 @PutMapping("/lesson/complete") @Transactional
 Map<String,Boolean> complete(@AuthenticationPrincipal Profile u,@RequestBody LessonAction r){
  if(r.slug()==null||r.slug().length()>120)throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid lesson");
  var rows=db.queryForList("SELECT id FROM lessons WHERE slug=?",UUID.class,r.slug());
  if(rows.isEmpty())throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Lesson not found");
  UUID id=rows.getFirst();
  db.update("INSERT INTO lesson_progress(user_id,lesson_id,completion_percent) VALUES(?,?,100) ON CONFLICT(user_id,lesson_id) DO UPDATE SET completion_percent=100,updated_at=now()",u.id(),id);
  int first=db.update("INSERT INTO xp_ledger(user_id,event_key,points) VALUES(?,?,20) ON CONFLICT DO NOTHING",u.id(),"lesson:"+id);
  if(first>0)db.update("INSERT INTO learning_events(user_id,event,lesson_id) VALUES(?,'complete',?)",u.id(),id);
  return Map.of("ok",true);
 }
}
