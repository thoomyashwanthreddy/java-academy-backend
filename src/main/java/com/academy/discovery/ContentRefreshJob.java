package com.academy.discovery;
import java.net.URI;
import java.net.URLEncoder;
import java.net.http.*;
import java.io.*;
import java.nio.ByteBuffer;
import java.util.concurrent.*;
import java.util.concurrent.Flow;
import java.nio.charset.StandardCharsets;
import java.time.*;
import java.util.*;
import java.util.regex.Pattern;
import org.springframework.stereotype.Component;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.scheduling.annotation.Scheduled;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.json.JsonMapper;

@Component
public class ContentRefreshJob {
 private static final Logger log=LoggerFactory.getLogger(ContentRefreshJob.class);
 private static final List<String> SOURCES=List.of("adoptium/temurin21-binaries","spring-projects/spring-boot","hibernate/hibernate-orm","apache/kafka","gradle/gradle","adoptium/temurin25-binaries","adoptium/temurin17-binaries","adoptium/temurin11-binaries","adoptium/temurin8-binaries","apache/maven","junit-team/junit5");
 private static final Pattern VIDEO=Pattern.compile("[A-Za-z0-9_-]{11}");
 private final JdbcTemplate db; private final boolean enabled; private final String key,github,youtube; private final int perRun;
 private final JsonMapper json=JsonMapper.builder().build();
 private final HttpClient client=HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(5)).followRedirects(HttpClient.Redirect.NEVER).build();
 public ContentRefreshJob(JdbcTemplate db,@Value("${academy.content-bot-enabled:false}") boolean enabled,
  @Value("${academy.youtube-api-key:}") String key,@Value("${academy.github-base:https://api.github.com}") String github,
  @Value("${academy.youtube-base:https://www.googleapis.com/youtube/v3}") String youtube,
  @Value("${academy.content-bot-test-mode:false}") boolean testMode,@Value("${academy.video-topics-per-run:2}") int perRun){
  this.db=db;this.enabled=enabled;this.key=key;this.github=checkedBase(github,"https://api.github.com",testMode);this.youtube=checkedBase(youtube,"https://www.googleapis.com/youtube/v3",testMode);this.perRun=Math.max(0,Math.min(20,perRun));
 }
 static String checkedBase(String value,String expected,boolean test){
  if(value.equals(expected))return value;
  URI u=URI.create(value);
  if(test&&"http".equals(u.getScheme())&&"127.0.0.1".equals(u.getHost())&&u.getUserInfo()==null&&u.getQuery()==null&&u.getFragment()==null)return value;
  throw new IllegalArgumentException("Invalid content provider base URL");
 }
 @Scheduled(initialDelayString="${academy.content-bot-initial-delay-ms:15000}",fixedDelayString="${academy.content-bot-interval-ms:86400000}")
 public void refresh(){
  if(!enabled){db.update("DELETE FROM lesson_videos WHERE checked_at <= now()-interval '30 days'");return;}
  UUID lease=UUID.randomUUID();
  if(db.update("UPDATE content_refresh_state SET lock_token=?,locked_until=now()+interval '15 minutes',last_attempt=now(),status='RUNNING',last_detail='' WHERE id=1 AND locked_until<=now()",lease)==0)return;
  int success=0,fail=0,items=0;
  try{
   // A bounded, trusted-source feed. The bot never edits source code or curriculum.
   for(String source:SOURCES){try{items+=releases(source);success++;}catch(Exception e){fail++;log.warn("Discovery source failed: {}",source);}}
   if(!key.isBlank()){
    try{refreshVideos();success++;}catch(Exception e){fail++;log.warn("Video curation provider failed");}
   }
   // Delete expired external video metadata rather than presenting old counts. Retain only
   // reviewed decisions while actively refreshing them; expired rows are removed.
   db.update("DELETE FROM lesson_videos WHERE checked_at <= now()-interval '30 days'");
   String status=fail==0?"SUCCESS":success==0?"FAILED":"PARTIAL";
   db.update("UPDATE content_refresh_state SET status=?,last_detail=?,last_success=CASE WHEN ? > 0 THEN now() ELSE last_success END WHERE id=1 AND lock_token=?",status,items+" release records processed; "+success+" successful source groups; "+fail+" failed.",success,lease);
  }finally{db.update("UPDATE content_refresh_state SET lock_token=NULL,locked_until=now() WHERE id=1 AND lock_token=?",lease);}
 }
 private int releases(String source)throws Exception{
  JsonNode arr=get(github+"/repos/"+source+"/releases?per_page=10",false);
  if(!arr.isArray())throw new IOException("Invalid release feed");
  int count=0;
  for(JsonNode item:arr){
   if(count>=10)break;
   if(item.path("draft").asBoolean(false)||item.path("prerelease").asBoolean(false))continue;
   String ext=item.path("id").asText(""),title=clip(item.path("name").asText(""),240),url=item.path("html_url").asText("");
   if(title.isBlank())title=clip(item.path("tag_name").asText(""),240);
   // Render only HTTPS links to the configured official repository, never arbitrary response URLs.
   if(!ext.matches("[0-9]{1,25}")||title.isBlank()||!url.startsWith("https://github.com/"+source+"/releases/tag/")||url.length()>1000)continue;
   var date=OffsetDateTime.parse(item.path("published_at").asText());
   if(date.isAfter(OffsetDateTime.now(ZoneOffset.UTC).plusDays(1)))continue;
   db.update("INSERT INTO discovery_feed(source,external_id,title,url,published_at,release_notes) VALUES(?,?,?,?,?,?) ON CONFLICT(source,external_id) DO UPDATE SET title=excluded.title,url=excluded.url,published_at=excluded.published_at,release_notes=excluded.release_notes,fetched_at=now()",source,ext,title,url,date,clip(item.path("body").asText(""),12000));count++;
  }
  return count;
 }
 private void refreshVideos()throws Exception{
  // Refresh up to 50 old IDs per daily run. Results removed or no longer public/embeddable
  // are immediately suppressed. New candidates are pending until a human reviews them.
  var old=db.queryForList("SELECT DISTINCT video_id FROM lesson_videos WHERE checked_at<now()-interval '7 days' ORDER BY video_id LIMIT 50",String.class);
  if(!old.isEmpty()){
   var found=details(old);
   for(String id:old){var v=found.get(id);if(v==null)db.update("DELETE FROM lesson_videos WHERE video_id=?",id);else db.update("UPDATE lesson_videos SET title=?,channel=?,views=?,checked_at=now(),embeddable=true WHERE video_id=?",v.title,v.channel,v.views,id);}
  }
  int cursor=db.queryForObject("SELECT video_cursor FROM content_refresh_state WHERE id=1",Integer.class);
  int size=db.queryForObject("SELECT count(*) FROM edition_lessons_v52 WHERE version=21",Integer.class);
  for(int i=0;i<perRun&&size>0;i++){
   var topic=db.queryForMap("SELECT l.id,l.title,m.slug AS module FROM edition_lessons_v52 el JOIN lessons l ON l.id=el.lesson_id JOIN modules m ON m.id=l.module_id WHERE el.version=21 ORDER BY m.sort_order,l.sort_order LIMIT 1 OFFSET ?",Math.floorMod(cursor,size));
   String query="Java backend "+topic.get("title")+" tutorial";
   if("modern-java".equals(topic.get("module"))||"core-java".equals(topic.get("module")))query="Java 21 "+topic.get("title")+" tutorial";
   var search=get(youtube+"/search?part=snippet&type=video&videoEmbeddable=true&videoSyndicated=true&safeSearch=strict&order=relevance&maxResults=10&q="+enc(query),true);
   if(!search.path("items").isArray())throw new IOException("Invalid video search");
   var ids=new LinkedHashSet<String>();
   for(var item:search.path("items")){String id=item.path("id").path("videoId").asText("");if(VIDEO.matcher(id).matches()&&ids.size()<10)ids.add(id);}
   if(!ids.isEmpty()){
    var candidates=details(new ArrayList<>(ids)).entrySet().stream().sorted(Comparator.<Map.Entry<String,VideoInfo>>comparingLong(e->e.getValue().views).reversed()).limit(3).toList();
    for(var e:candidates){var v=e.getValue();db.update("INSERT INTO lesson_videos(lesson_id,video_id,title,channel,views) VALUES(?,?,?,?,?) ON CONFLICT(lesson_id,video_id) DO UPDATE SET title=excluded.title,channel=excluded.channel,views=excluded.views,checked_at=now(),embeddable=true",topic.get("id"),e.getKey(),v.title,v.channel,v.views);}
   }
   cursor=Math.floorMod(cursor+1,size);db.update("UPDATE content_refresh_state SET video_cursor=? WHERE id=1",cursor);
  }
 }
 private record VideoInfo(String title,String channel,long views){}
 private Map<String,VideoInfo> details(List<String> ids)throws Exception{
  var arr=get(youtube+"/videos?part=snippet,status,statistics&id="+enc(String.join(",",ids)),true).path("items");
  if(!arr.isArray())throw new IOException("Invalid video details");
  Map<String,VideoInfo> result=new HashMap<>();
  for(var item:arr){
   String id=item.path("id").asText("");var s=item.path("status");var snippet=item.path("snippet");
   if(!ids.contains(id)||!s.path("embeddable").asBoolean(false)||!"public".equals(s.path("privacyStatus").asText())||!"none".equals(snippet.path("liveBroadcastContent").asText()))continue;
   try{long views=Long.parseLong(item.path("statistics").path("viewCount").asText());String title=clip(snippet.path("title").asText(""),240),channel=clip(snippet.path("channelTitle").asText(""),150);if(views>=0&&!title.isBlank()&&!channel.isBlank())result.put(id,new VideoInfo(title,channel,views));}catch(NumberFormatException ignored){}
  }
  return result;
 }
 private JsonNode get(String url,boolean video)throws Exception{
  var request=HttpRequest.newBuilder(URI.create(url)).timeout(Duration.ofSeconds(12)).header("Accept","application/json").header("User-Agent","Java-Backend-Academy/3").GET();
  if(video)request.header("X-Goog-Api-Key",key);else request.header("X-GitHub-Api-Version","2022-11-28");
  var future=client.sendAsync(request.build(),info->new LimitedBody());
  try{
   var response=future.get(12,TimeUnit.SECONDS);
   if(response.statusCode()!=200)throw new IOException("Provider unavailable: "+response.statusCode());
   return json.readTree(response.body());
  }finally{if(!future.isDone())future.cancel(true);}
 }
 // Enforce a body size limit even for chunked responses and apply a full-response deadline.
 private static final class LimitedBody implements HttpResponse.BodySubscriber<byte[]> {
  private final CompletableFuture<byte[]> result=new CompletableFuture<>();
  private final ByteArrayOutputStream bytes=new ByteArrayOutputStream();
  private Flow.Subscription subscription;
  public CompletionStage<byte[]> getBody(){return result;}
  public void onSubscribe(Flow.Subscription s){subscription=s;s.request(1);}
  public void onNext(List<ByteBuffer> buffers){
   try{for(var b:buffers){if(b.remaining()>1_500_000-bytes.size()){subscription.cancel();result.completeExceptionally(new IOException("Provider payload too large"));return;}
    byte[] chunk=new byte[b.remaining()];b.get(chunk);bytes.write(chunk);}
    subscription.request(1);
   }catch(Exception e){subscription.cancel();result.completeExceptionally(e);}
  }
  public void onError(Throwable t){result.completeExceptionally(t);}
  public void onComplete(){result.complete(bytes.toByteArray());}
 }
 private static String enc(String s){return URLEncoder.encode(s,StandardCharsets.UTF_8);}
 private static String clip(String s,int max){return s.substring(0,Math.min(s.length(),max));}
}
