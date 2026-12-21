package com.academy.discovery;
import java.util.*;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.*;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;
@RestController @RequestMapping("/api/v1/discovery")
public class DiscoveryController {
 private final JdbcTemplate db; private final boolean enabled, videos;
 public DiscoveryController(JdbcTemplate db,@Value("${academy.content-bot-enabled:false}") boolean enabled,@Value("${academy.youtube-api-key:}") String key){this.db=db;this.enabled=enabled;this.videos=!key.isBlank();}
 @GetMapping Map<String,Object> discover(){
  var daily=db.queryForList("""
    SELECT l.slug,l.title,l.summary,m.title AS module,l.estimated_minutes AS "estimatedMinutes"
    FROM edition_lessons_v52 el JOIN lessons l ON l.id=el.lesson_id JOIN modules m ON m.id=l.module_id
    WHERE el.version=21 ORDER BY m.sort_order,l.sort_order
    LIMIT 1 OFFSET (SELECT mod((current_timestamp AT TIME ZONE 'UTC')::date-date '2020-01-01',greatest(count(*)::int,1)) FROM edition_lessons_v52 WHERE version=21)
    """);
  var feed=db.queryForList("SELECT source,title,source_url AS url,published_at AS \"publishedAt\",updated_at AS \"fetchedAt\" FROM editorial_articles WHERE status='PUBLISHED' ORDER BY published_at DESC,id DESC LIMIT 30");
  var state=db.queryForMap("SELECT last_attempt AS \"lastAttempt\",last_success AS \"lastSuccess\",status,last_detail AS detail FROM content_refresh_state WHERE id=1");
  state.put("enabled",enabled);state.put("videosEnabled",videos);
  var result=new LinkedHashMap<String,Object>();result.put("daily",daily.isEmpty()?null:daily.getFirst());result.put("updates",feed);result.put("bot",state);return result;
 }
 @GetMapping("/videos/{slug}") List<Map<String,Object>> videos(@PathVariable String slug){
  if(db.queryForObject("SELECT count(*) FROM lessons WHERE slug=?",Integer.class,slug)==0)throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Lesson not found");
  // Stale or non-embeddable results are never displayed; metadata is periodically refreshed.
  return db.queryForList("""
    SELECT v.video_id AS "videoId",v.title,v.channel,v.views,v.checked_at AS "checkedAt"
    FROM lesson_videos v JOIN lessons l ON l.id=v.lesson_id
    WHERE l.slug=? AND v.review_status='APPROVED' AND v.embeddable AND v.checked_at>now()-interval '29 days'
    ORDER BY v.views DESC,v.video_id LIMIT 3
    """,slug);
 }
}
