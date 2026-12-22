package com.academy.enhancement;
import com.academy.editorial.EditorialPolicy;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import java.util.*;

/** Proposals never change canonical lesson IDs or markdown. A reviewer publishes an independently versioned lesson addendum. */
@Service
public class FreshnessService {
 private final JdbcTemplate db;
 public FreshnessService(JdbcTemplate db){this.db=db;}
 @Transactional public int collect(){
  var candidates=db.queryForList("""
    SELECT c.lesson_id,d.source,d.external_id,d.url,d.title,d.published_at,d.release_notes
    FROM curriculum_source_mapping c JOIN discovery_feed d ON d.source=c.source
    WHERE d.published_at>=now()-interval '120 days'
    AND NOT EXISTS(SELECT 1 FROM curriculum_update u WHERE u.lesson_id=c.lesson_id AND u.source=d.source AND u.external_id=d.external_id)
    ORDER BY d.published_at DESC,c.lesson_id,d.external_id LIMIT 200
    """);
  int count=0;
  for(var r:candidates){
   String source=(String)r.get("source"),external=(String)r.get("external_id"),url=(String)r.get("url");
   if(!EditorialPolicy.sourceAllowed(source,external,url))continue;
   String title=Objects.toString(r.get("title"),"").strip();if(title.isBlank())continue;
   count+=db.update("""
    INSERT INTO curriculum_update(lesson_id,source,external_id,source_url,source_title,source_published_at,evidence)
    VALUES(?,?,?,?,?,?,?) ON CONFLICT(lesson_id,source,external_id) DO NOTHING
    """,r.get("lesson_id"),source,external,url,title.substring(0,Math.min(240,title.length())),r.get("published_at"),Objects.toString(r.get("release_notes"),""));
  }
  return count;
 }
 public List<Map<String,Object>> queue(){
  return db.queryForList("""
   SELECT u.id,l.slug,l.title AS lesson,u.source,u.source_title AS "sourceTitle",u.source_url AS url,u.evidence,
   u.status,u.reviewed_text AS "reviewedText",u.revision,u.created_at AS "createdAt"
   FROM curriculum_update u JOIN lessons l ON l.id=u.lesson_id
   ORDER BY CASE WHEN u.status='PENDING' THEN 0 ELSE 1 END,u.created_at DESC,u.id DESC LIMIT 100
   """);
 }
 public List<Map<String,Object>> published(String slug){
  return db.queryForList("""
    SELECT u.id,u.source_title AS title,u.source_url AS url,u.reviewed_text AS body,u.reviewed_at AS "reviewedAt",u.revision
    FROM curriculum_update u JOIN lessons l ON l.id=u.lesson_id
    WHERE l.slug=? AND u.status='PUBLISHED' ORDER BY u.reviewed_at DESC,u.id DESC LIMIT 20
    """,slug);
 }
 public List<Map<String,Object>> history(long id){
  return db.queryForList("SELECT revision,status,reviewed_text AS body,reviewed_at AS \"reviewedAt\" FROM curriculum_update_history WHERE update_id=? ORDER BY revision DESC LIMIT 30",id);
 }
 @Transactional public Map<String,Object> decide(long id,int expected,String decision,String text,UUID reviewer){
  var rows=db.queryForList("SELECT status,revision,source,external_id,source_url,reviewed_text FROM curriculum_update WHERE id=? FOR UPDATE",id);
  if(rows.isEmpty())throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Proposal not found");
  var r=rows.getFirst();String current=(String)r.get("status");
  if(((Number)r.get("revision")).intValue()!=expected)throw new ResponseStatusException(HttpStatus.CONFLICT,"Proposal was changed; refresh the queue");
  boolean publish=decision.equals("PUBLISH")||decision.equals("CORRECT");
  boolean allowed=switch(decision){case "PUBLISH","SAVE","REJECT"->current.equals("PENDING");case "CORRECT","RETRACT"->current.equals("PUBLISHED");default->false;};
  if(!allowed)throw new ResponseStatusException(HttpStatus.CONFLICT,"Decision not available for this status");
  String next=switch(decision){case "PUBLISH","CORRECT"->"PUBLISHED";case "SAVE"->"PENDING";case "REJECT"->"REJECTED";default->"RETRACTED";};
  String body=Objects.toString(text,"").strip();
  if(publish&&(body.length()<100||!EditorialPolicy.sourceAllowed((String)r.get("source"),(String)r.get("external_id"),(String)r.get("source_url"))))
   throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Provide at least 100 characters of reviewed original applicability notes.");
  if(decision.equals("RETRACT")||decision.equals("REJECT"))body=(String)r.get("reviewed_text");
  db.update("UPDATE curriculum_update SET status=?,reviewed_text=?,revision=revision+1,reviewed_at=now(),reviewer_id=? WHERE id=?",next,body,reviewer,id);
  db.update("INSERT INTO curriculum_update_history(update_id,revision,status,reviewed_text,reviewer_id) VALUES(?,?,?,?,?)",id,expected+1,next,body,reviewer);
  return Map.of("status",next,"revision",expected+1);
 }
}
