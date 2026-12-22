package com.academy.editorial;
import java.time.OffsetDateTime;
import java.util.*;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;

@Service
public class EditorialService {
 private final JdbcTemplate db;
 public EditorialService(JdbcTemplate db){this.db=db;}
 /** All input is bounded release metadata already fetched by the existing official-source job.
  * Drafts are templates, NOT supposed to be AI-authored or verified news. Repeated runs preserve human edits. */
 @Transactional public int draftNew(){
  var candidates=db.queryForList("""
   SELECT source,external_id,title,url,published_at FROM discovery_feed
   WHERE published_at>=now()-interval '120 days' ORDER BY published_at DESC LIMIT 100
   """);
  int created=0;
  for(var r:candidates){
   String source=(String)r.get("source"),id=(String)r.get("external_id"),url=(String)r.get("url"),title=(String)r.get("title");
   if(!EditorialPolicy.sourceAllowed(source,id,url)||title==null||title.isBlank())continue;
   String headline=title.strip();if(headline.length()>240)headline=headline.substring(0,240);
   String body="REVIEW REQUIRED — upstream release metadata only. Read the linked release notes, verify the exact version and applicability. Explain the change in your own words, what it means for Java developers, and a recommended next step. Do not publish this placeholder.";
   created+=db.update("""
     INSERT INTO editorial_articles(source,external_id,source_url,source_published_at,title,body)
     SELECT source,external_id,url,published_at,?,? FROM discovery_feed WHERE source=? AND external_id=?
     ON CONFLICT(source,external_id) DO NOTHING
     """,headline,body,source,id);
  }
  return created;
 }
 public Map<String,Object> health(){
  return db.queryForMap("""
   SELECT status,last_attempt AS "lastAttempt",last_success AS "lastSuccess",last_detail AS detail,
    (SELECT count(*) FROM editorial_articles WHERE status='DRAFT')::int AS drafts,
    (SELECT count(*) FROM editorial_articles WHERE status='PUBLISHED')::int AS published
   FROM content_refresh_state WHERE id=1
   """);
 }
 public List<Map<String,Object>> history(long id){
  return db.queryForList("SELECT revision,status,title,body,reviewed_at AS \"reviewedAt\" FROM editorial_review_history WHERE article_id=? ORDER BY revision DESC LIMIT 30",id);
 }
 public Map<String,Object> evidence(long id){
  var rows=db.queryForList("""
   SELECT a.title,a.source,a.external_id,a.source_url,a.status,coalesce(d.release_notes,'') AS notes
   FROM editorial_articles a LEFT JOIN discovery_feed d ON d.source=a.source AND d.external_id=a.external_id WHERE a.id=?
   """,id);
  if(rows.isEmpty())throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Article not found");
  return rows.getFirst();
 }
 /** Only the configured reviewer can access this queue through the controller. */
 public List<Map<String,Object>> communityQueue(){
  return db.queryForList("""
   SELECT p.id,p.title,p.body,p.category,p.status,u.display_name AS author,
     p.created_at AS "createdAt",
     (SELECT count(*) FROM community_feed_reports r WHERE r.post_id=p.id)::int AS reports,
     ARRAY_TO_STRING(ARRAY(SELECT reason FROM community_feed_reports r WHERE r.post_id=p.id ORDER BY r.created_at DESC LIMIT 10), chr(10)) AS reasons
   FROM community_feed_posts p JOIN users u ON u.id=p.user_id
   WHERE p.status='PENDING' OR (p.status='VISIBLE' AND EXISTS(SELECT 1 FROM community_feed_reports r WHERE r.post_id=p.id))
   ORDER BY CASE WHEN p.status='PENDING' THEN 0 ELSE 1 END,p.created_at DESC LIMIT 100
   """);
 }
 @Transactional public Map<String,Boolean> moderate(UUID id,String expected,String decision){
  if(!Set.of("PENDING","VISIBLE").contains(expected)||!Set.of("VISIBLE","REJECTED").contains(decision))
   throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid moderation decision");
  if(db.update("UPDATE community_feed_posts SET status=?,reviewed_at=now() WHERE id=? AND status=?",decision,id,expected)!=1)
   throw new ResponseStatusException(HttpStatus.CONFLICT,"Post removed or status changed. Refresh the queue.");
  if(decision.equals("VISIBLE"))db.update("DELETE FROM community_feed_reports WHERE post_id=?",id);
  return Map.of("ok",true);
 }
 public List<Map<String,Object>> published(){
  return db.queryForList("""
    SELECT id,title,body,source,source_url AS url, source_published_at AS "sourcePublishedAt",published_at AS "publishedAt",updated_at AS "reviewedAt",revision
    FROM editorial_articles WHERE status='PUBLISHED' ORDER BY published_at DESC,id DESC LIMIT 50
    """);
 }
 public List<Map<String,Object>> queue(){
  return db.queryForList("""
    SELECT a.id,a.title,a.body,a.source,a.source_url AS url,a.source_published_at AS "sourcePublishedAt",a.status,a.revision,a.updated_at AS "updatedAt",
           coalesce(d.release_notes,'') AS "releaseNotes"
    FROM editorial_articles a LEFT JOIN discovery_feed d ON d.source=a.source AND d.external_id=a.external_id
    ORDER BY CASE WHEN a.status='DRAFT' THEN 0 ELSE 1 END,a.updated_at DESC,a.id DESC LIMIT 100
    """);
 }
 @Transactional public Map<String,Object> review(long id,int expected,String action,String title,String body,UUID reviewer){
  var rows=db.queryForList("SELECT status,revision,source,external_id,source_url,title,body FROM editorial_articles WHERE id=? FOR UPDATE",id);
  if(rows.isEmpty())throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Article not found");
  var old=rows.getFirst();
  if(((Number)old.get("revision")).intValue()!=expected||!EditorialPolicy.transition((String)old.get("status"),action))
   throw new ResponseStatusException(HttpStatus.CONFLICT,"Draft changed or transition unavailable; refresh the queue.");
  String next=switch(action){case "PUBLISH","CORRECT"->"PUBLISHED";case "SAVE_DRAFT"->"DRAFT";case "REJECT"->"REJECTED";case "RETRACT"->"RETRACTED";default->throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid decision");};
  if(action.equals("PUBLISH")||action.equals("CORRECT")){
   if(title==null||title.isBlank()||title.strip().length()>240||body==null||body.strip().length()<100||body.length()>12000||body.contains("REVIEW REQUIRED")||!EditorialPolicy.sourceAllowed((String)old.get("source"),(String)old.get("external_id"),(String)old.get("source_url")))
    throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Write an original reviewed article of at least 100 characters; remove the draft placeholder.");
   title=title.strip();body=body.strip();
  } else if(action.equals("SAVE_DRAFT")){
   if(title==null||title.isBlank()||title.length()>240||body==null||body.isBlank()||body.length()>12000)
    throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Provide a draft title and body.");
   title=title.strip();body=body.strip();
  } else {title=(String)old.get("title");body=(String)old.get("body");}
  db.update("""
   UPDATE editorial_articles SET title=?,body=?,status=?,revision=revision+1,updated_at=now(),
   published_at=CASE WHEN ?='PUBLISH' THEN now() ELSE published_at END,reviewed_by=? WHERE id=?
   """,title,body,next,action,reviewer,id);
  db.update("INSERT INTO editorial_review_history(article_id,revision,status,title,body,reviewer_id) VALUES(?,?,?,?,?,?)",id,expected+1,next,title,body,reviewer);
  return Map.of("id",id,"status",next,"revision",expected+1);
 }
}
