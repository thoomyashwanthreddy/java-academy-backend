package com.academy.experience;

import com.academy.auth.AuthService.Profile;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import java.util.*;

@RestController
@RequestMapping("/api/v1")
public class PracticeCatalogController {
 private final JdbcTemplate db;
 public PracticeCatalogController(JdbcTemplate db){this.db=db;}
 private static final Set<Integer> EDITIONS=Set.of(8,11,17,21,25,27);
 private static final Set<String> LEVELS=Set.of("Beginner","Intermediate","Advanced");
 private static final String JOIN=" FROM practice_catalog p JOIN lessons l ON l.id=p.lesson_id JOIN modules m ON m.id=l.module_id ";
 private static final String FIELDS="p.id,p.coding_id AS \"codingId\",p.min_version AS \"minVersion\",p.difficulty,p.format,p.title,p.context,p.editorial_state AS \"editorialState\",l.slug AS \"topicId\",l.title AS topic,m.slug AS \"moduleId\",m.title AS module";
 
 private static UUID uid(Profile u){return u==null?null:u.id();}
 private Map<String,Object> find(String id,Profile u){
  return db.queryForList("SELECT "+FIELDS+", (p.payload - 'solution' - 'explain' - 'hints' - 'answer' - 'harness' - 'tests')::text AS payload,coalesce(g.answer,'') AS answer,coalesce(g.reviewed,false) AS reviewed"+JOIN+
    "LEFT JOIN guided_practice_progress g ON g.challenge_id=p.id AND g.user_id=? WHERE p.min_version<=27 AND (p.id=? OR p.coding_id=?)",uid(u),id,id)
    .stream().findFirst().orElseThrow(()->new ResponseStatusException(HttpStatus.NOT_FOUND,"Practice item not found"));
 }
 @GetMapping("/public/practice-bank")
 public Map<String,Object> list(@AuthenticationPrincipal Profile u,@RequestParam(defaultValue="0") int edition,
  @RequestParam(defaultValue="") String difficulty,@RequestParam(defaultValue="") String module,
  @RequestParam(defaultValue="") String topic,@RequestParam(defaultValue="") String format,
  @RequestParam(defaultValue="") String q,@RequestParam(defaultValue="1") int page,@RequestParam(defaultValue="30") int size){
  if((edition!=0&&!EDITIONS.contains(edition))||(!difficulty.isEmpty()&&!LEVELS.contains(difficulty))||q.length()>150||module.length()>120||topic.length()>120||format.length()>80||page<1||page>1000||size<1||size>100)
   throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid practice filter");
  String where=" WHERE p.min_version<=27 AND (?=0 OR p.min_version<=?) AND (?='' OR p.difficulty=?) AND (?='' OR m.slug=?) AND (?='' OR l.slug=?) AND (?='' OR p.format=?) AND position(? in lower(p.title||' '||l.title||' '||m.title||' '||p.context))>0 ";
  Object[] args={edition,edition,difficulty,difficulty,module,module,topic,topic,format,format,q.strip().toLowerCase(Locale.ROOT)};
  int total=Objects.requireNonNull(db.queryForObject("SELECT count(*)::int"+JOIN+where,Integer.class,args));
  var all=new ArrayList<Object>();all.add(uid(u));all.add(uid(u));all.addAll(Arrays.asList(args));all.add(size);all.add((page-1)*size);
  var rows=db.queryForList("SELECT "+FIELDS+",coalesce(g.reviewed,false) AS reviewed,EXISTS(SELECT 1 FROM coding_attempts a WHERE a.user_id=? AND a.problem_id=p.coding_id AND a.passed=a.total) AS solved"+JOIN+
   "LEFT JOIN guided_practice_progress g ON g.challenge_id=p.id AND g.user_id=?"+where+
   "ORDER BY CASE p.difficulty WHEN 'Beginner' THEN 1 WHEN 'Intermediate' THEN 2 ELSE 3 END,m.sort_order,l.sort_order,p.title,p.id LIMIT ? OFFSET ?",all.toArray());
  return Map.of("items",rows,"total",total,"page",page,"size",size);
 }
 @GetMapping("/public/practice-bank/stats")
 public Map<String,Object> stats(){
  return Map.of("total",db.queryForObject("SELECT count(*)::int FROM practice_catalog WHERE min_version<=27",Integer.class),
   "runnerBacked",db.queryForObject("SELECT count(*)::int FROM practice_catalog WHERE min_version<=27 AND coding_id IS NOT NULL",Integer.class),
   "difficulty",db.queryForList("SELECT difficulty,count(*)::int AS total FROM practice_catalog WHERE min_version<=27 GROUP BY difficulty"),
   "modules",db.queryForList("SELECT slug,title FROM modules ORDER BY sort_order"),
   "topics",db.queryForList("SELECT l.slug,l.title,m.slug AS module,lm.min_version AS \"minVersion\" FROM lessons l JOIN modules m ON m.id=l.module_id JOIN lesson_catalog_metadata lm ON lm.lesson_id=l.id WHERE lm.min_version<=27 ORDER BY m.sort_order,l.sort_order"));
 }
 @GetMapping("/public/practice-bank/{id}") public Map<String,Object> detail(@PathVariable String id,@AuthenticationPrincipal Profile u){return find(id,u);}
 @GetMapping("/practice-bank/{id}/hint")
 public List<String> hint(@PathVariable String id,@RequestParam(defaultValue="1") int count){
  if(count<1||count>3)throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid hint count");
  String key=(String)find(id,null).get("id");
  return db.queryForList("SELECT value FROM practice_catalog p CROSS JOIN LATERAL jsonb_array_elements_text(coalesce(p.payload->'hints','[]'::jsonb)) WITH ORDINALITY h(value,ord) WHERE p.id=? AND h.ord<=? ORDER BY h.ord",String.class,key,count);
 }
 @GetMapping("/practice-bank/{id}/solution")
 public Map<String,Object> solution(@PathVariable String id){
  String key=(String)find(id,null).get("id");
  return db.queryForMap("SELECT coalesce(payload->>'solution','') AS solution,coalesce(payload->>'explain','') AS explanation FROM practice_catalog WHERE id=?",key);
 }
 public record Review(@NotNull @Size(max=12000) String answer,boolean reviewed){}
 @PutMapping("/practice-bank/{id}/review")
 public Map<String,Object> review(@PathVariable String id,@AuthenticationPrincipal Profile u,@Valid @RequestBody Review r){
  var p=find(id,u);if(p.get("codingId")!=null)throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Use the coding submission flow");
  if(r.reviewed()&&r.answer().isBlank())throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Write your answer before self-review");
  db.update("INSERT INTO guided_practice_progress(user_id,challenge_id,answer,reviewed) VALUES(?,?,?,?) ON CONFLICT(user_id,challenge_id) DO UPDATE SET answer=excluded.answer,reviewed=excluded.reviewed,updated_at=now()",u.id(),p.get("id"),r.answer(),r.reviewed());
  return Map.of("reviewed",r.reviewed());
 }
}
