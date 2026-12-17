package com.academy.common;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.HexFormat;
import java.util.UUID;
@Service
public class UsageLimits {
 private final JdbcTemplate db;
 public UsageLimits(JdbcTemplate db){this.db=db;}
 public int consume(UUID uid,String kind,int units,int limit){
  if(units<1||units>limit)throw new ResponseStatusException(HttpStatus.TOO_MANY_REQUESTS,"Daily "+kind+" limit reached.");
  var rows=db.queryForList("""
   INSERT INTO daily_usage(user_id,kind,day,used) VALUES(?,?,(now() AT TIME ZONE 'UTC')::date,?)
   ON CONFLICT(user_id,kind,day) DO UPDATE SET used=daily_usage.used+excluded.used
   WHERE daily_usage.used+excluded.used<=? RETURNING used
   """,Integer.class,uid,kind,units,limit);
  if(rows.isEmpty())throw new ResponseStatusException(HttpStatus.TOO_MANY_REQUESTS,"Daily "+kind+" limit reached. Try again tomorrow (UTC).");
  return limit-rows.getFirst();
 }
 public int used(UUID uid,String kind){return db.queryForObject("SELECT coalesce((SELECT used FROM daily_usage WHERE user_id=? AND kind=? AND day=(now() AT TIME ZONE 'UTC')::date),0)",Integer.class,uid,kind);}
 public void auth(String bucket,int limit){
  String hashed;
  try{hashed=HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bucket.getBytes(StandardCharsets.UTF_8)));}catch(Exception e){throw new IllegalStateException(e);}
  db.update("DELETE FROM auth_throttle WHERE window_start<now()-interval '1 day'");
  int count=db.queryForObject("""
    INSERT INTO auth_throttle(bucket,window_start,attempts) VALUES(?,now(),1)
    ON CONFLICT(bucket) DO UPDATE SET
    attempts=CASE WHEN auth_throttle.window_start<now()-interval '10 minutes' THEN 1 ELSE least(auth_throttle.attempts+1,100000) END,
    window_start=CASE WHEN auth_throttle.window_start<now()-interval '10 minutes' THEN now() ELSE auth_throttle.window_start END
    RETURNING attempts
    """,Integer.class,hashed);
  if(count>limit)throw new ResponseStatusException(HttpStatus.TOO_MANY_REQUESTS,"Too many authentication attempts. Try again in 10 minutes.");
 }
}
