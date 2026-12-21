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
 public List<Map<String,Object>> published(){
  return db.queryForList("""
    SELECT id,title,body,source,source_url AS url, source_published_at AS "sourcePublishedAt",published_at AS "publishedAt",updated_at AS "reviewedAt",revision
    FROM editorial_articles WHERE status='PUBLISHED' ORDER BY published_at DESC,id DESC LIMIT 50
    """);
 }
 public List<Map<String,Object>> queue(){
  return db.queryForList("""
    SELECT id,title,body,source,source_url AS url,source_published_at AS "sourcePublishedAt",status,revision,updated_at AS "updatedAt"
    FROM editorial_articles ORDER BY CASE WHEN status='DRAFT' THEN 0 ELSE 1 END,updated_at DESC,id DESC LIMIT 100
    """);
 }
 @Transactional public Map<String,Object> review(long id,int expected,String action,String title,String body,UUID reviewer){
  var rows=db.queryForList("SELECT status,revision,source,external_id,source_url,title,body FROM editorial_articles WHERE id=? FOR UPDATE",id);
  if(rows.isEmpty())throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Article not found");
  var old=rows.getFirst();
  if(((Number)old.get("revision")).intValue()!=expected||!EditorialPolicy.transition((String)old.get("status"),action))
   throw new ResponseStatusException(HttpStatus.CONFLICT,"Draft changed or transition unavailable; refresh the queue.");
  String next=switch(action){case "PUBLISH"->"PUBLISHED";case "REJECT"->"REJECTED";case "RETRACT"->"RETRACTED";default->throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid decision");};
  if(action.equals("PUBLISH")){
   if(title==null||title.isBlank()||title.strip().length()>240||body==null||body.strip().length()<100||body.length()>12000||body.contains("REVIEW REQUIRED")||!EditorialPolicy.sourceAllowed((String)old.get("source"),(String)old.get("external_id"),(String)old.get("source_url")))
    throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Write an original reviewed article of at least 100 characters; remove the draft placeholder.");
   title=title.strip();body=body.strip();
  } else {title=(String)old.get("title");body=(String)old.get("body");}
  db.update("""
   UPDATE editorial_articles SET title=?,body=?,status=?,revision=revision+1,updated_at=now(),
   published_at=CASE WHEN ?='PUBLISHED' THEN now() ELSE published_at END,reviewed_by=? WHERE id=?
   """,title,body,next,next,reviewer,id);
  db.update("INSERT INTO editorial_review_history(article_id,revision,status,title,body,reviewer_id) VALUES(?,?,?,?,?,?)",id,expected+1,next,title,body,reviewer);
  return Map.of("id",id,"status",next,"revision",expected+1);
 }
}
