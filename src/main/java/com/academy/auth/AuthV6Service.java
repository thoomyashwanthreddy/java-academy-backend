package com.academy.auth;

import java.net.URI;
import java.net.URLEncoder;
import java.net.http.*;
import java.nio.charset.StandardCharsets;
import java.security.*;
import java.time.Duration;
import java.util.*;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.json.JsonMapper;

@Service
public class AuthV6Service {
 private final JdbcTemplate db;
 private final AuthService auth;
 private final String frontend,callback,mailKey,mailFrom,googleId,googleSecret,githubId,githubSecret;
 private final SecureRandom random=new SecureRandom();
 private final JsonMapper json=JsonMapper.builder().build();
 private final HttpClient http=HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(8)).build();
 public AuthV6Service(JdbcTemplate db,AuthService auth,
 @Value("${academy.public-frontend-url:http://localhost:3000}") String frontend,
 @Value("${academy.public-backend-url:http://localhost:8080}") String callback,
 @Value("${academy.mail-key:}") String mailKey,@Value("${academy.mail-from:}") String mailFrom,
 @Value("${academy.google-id:}") String googleId,@Value("${academy.google-secret:}") String googleSecret,
 @Value("${academy.github-id:}") String githubId,@Value("${academy.github-secret:}") String githubSecret){
  this.db=db;this.auth=auth;this.frontend=strip(frontend);this.callback=strip(callback);
  this.mailKey=mailKey;this.mailFrom=mailFrom;this.googleId=googleId;this.googleSecret=googleSecret;this.githubId=githubId;this.githubSecret=githubSecret;
 }
 private String strip(String s){return s.replaceAll("/+$","");}
 public Map<String,Boolean> providers(){return Map.of("emailRegistration",!mailKey.isBlank()&&!mailFrom.isBlank(),"google",!googleId.isBlank()&&!googleSecret.isBlank(),"github",!githubId.isBlank()&&!githubSecret.isBlank());}
 public String frontend(){return frontend;}
 public String callback(String p){return callback+"/api/v1/auth/v6/oauth/"+p+"/callback";}
 private String entry(String p){if(!Set.of("google","github").contains(p)||!Boolean.TRUE.equals(providers().get(p)))throw new ResponseStatusException(HttpStatus.SERVICE_UNAVAILABLE,"Provider is not configured");return p.equals("google")?googleId:githubId;}
 private String secret(String p){return p.equals("google")?googleSecret:githubSecret;}
 public String randomToken(){byte[] b=new byte[32];random.nextBytes(b);return Base64.getUrlEncoder().withoutPadding().encodeToString(b);}
 private String hash(String t){try{return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(t.getBytes(StandardCharsets.UTF_8)));}catch(Exception e){throw new IllegalStateException(e);}}
 private String enc(String v){return URLEncoder.encode(v,StandardCharsets.UTF_8);}
 private String form(Map<String,String> args){return String.join("&",args.entrySet().stream().map(e->enc(e.getKey())+"="+enc(e.getValue())).toList());}
 private String ticket(String purpose,UUID user,String detail,int seconds){String t=randomToken();db.update("DELETE FROM academy_auth_ticket WHERE expires_at<=now()");db.update("INSERT INTO academy_auth_ticket(token_hash,purpose,user_id,detail,expires_at) VALUES(?,?,?,?,now()+make_interval(secs => ?))",hash(t),purpose,user,detail,seconds);return t;}
 private Map<String,Object> consume(String t,String purpose){
  if(t==null||!t.matches("[A-Za-z0-9_-]{43}"))throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid or expired link");
  var rows=db.queryForList("DELETE FROM academy_auth_ticket WHERE token_hash=? AND purpose=? AND expires_at>now() RETURNING user_id,detail",hash(t),purpose);
  if(rows.isEmpty())throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid or expired link");return rows.getFirst();
 }
 private JsonNode request(String url,String bearer,String contentType,String payload){
  try{
   var b=HttpRequest.newBuilder(URI.create(url)).timeout(Duration.ofSeconds(15)).header("Accept","application/json").header("User-Agent","Java-Brew");
   if(bearer!=null)b.header("Authorization","Bearer "+bearer);
   if(payload!=null)b.header("Content-Type",contentType).POST(HttpRequest.BodyPublishers.ofString(payload));else b.GET();
   var r=http.send(b.build(),HttpResponse.BodyHandlers.ofString());
   if(r.statusCode()<200||r.statusCode()>=300)throw new ResponseStatusException(HttpStatus.BAD_GATEWAY,"External identity or mail provider unavailable");
   return json.readTree(r.body());
  }catch(ResponseStatusException e){throw e;}catch(Exception e){if(e instanceof InterruptedException)Thread.currentThread().interrupt();throw new ResponseStatusException(HttpStatus.BAD_GATEWAY,"External provider unavailable");}
 }
 @Transactional public void register(String email,String name,String password,String level){
  if(!Boolean.TRUE.equals(providers().get("emailRegistration")))throw new ResponseStatusException(HttpStatus.SERVICE_UNAVAILABLE,"Email registration is not configured; existing learners can sign in.");
  UUID id=auth.registerPending(email,name,password,level);sendVerification(id,email.trim().toLowerCase(Locale.ROOT));
 }
 private void sendVerification(UUID id,String email){
  db.update("DELETE FROM academy_auth_ticket WHERE user_id=? AND purpose='verify'",id);
  String code=ticket("verify",id,null,86400);
  request("https://api.resend.com/emails",mailKey,"application/json",json.writeValueAsString(Map.of("from",mailFrom,"to",List.of(email),"subject","Verify your Java Brew email","text","Open this one-time link to verify your account: "+frontend+"/#verify-email/"+code+"\nExpires in 24 hours. Ignore if you did not request it.")));
 }
 @Transactional public void resend(String email){
  if(!Boolean.TRUE.equals(providers().get("emailRegistration")))throw new ResponseStatusException(HttpStatus.SERVICE_UNAVAILABLE,"Email registration unavailable");
  var rows=db.queryForList("SELECT id,email FROM users WHERE email=? AND NOT email_verified",email.trim().toLowerCase(Locale.ROOT));if(!rows.isEmpty())sendVerification((UUID)rows.getFirst().get("id"),(String)rows.getFirst().get("email"));
 }
 @Transactional public void requestReset(String email){
  if(!Boolean.TRUE.equals(providers().get("emailRegistration")))throw new ResponseStatusException(HttpStatus.SERVICE_UNAVAILABLE,"Password recovery unavailable");
  var rows=db.queryForList("SELECT id,email FROM users WHERE email=? AND email_verified",email.trim().toLowerCase(Locale.ROOT));
  if(rows.isEmpty())return;
  UUID uid=(UUID)rows.getFirst().get("id");db.update("DELETE FROM academy_auth_ticket WHERE user_id=? AND purpose='reset'",uid);
  String code=ticket("reset",uid,null,1800);
  request("https://api.resend.com/emails",mailKey,"application/json",json.writeValueAsString(Map.of("from",mailFrom,"to",List.of(rows.getFirst().get("email")),"subject","Reset your Java Brew password","text","Open this one-time link: "+frontend+"/#reset-password/"+code+"\nExpires in 30 minutes. Ignore if you did not request it.")));
 }
 @Transactional public void resetPassword(String t,String password){
  if(password.getBytes(StandardCharsets.UTF_8).length>72||password.length()<10)throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Password must be 10 characters and at most 72 UTF-8 bytes");
  UUID uid=(UUID)consume(t,"reset").get("user_id");db.update("UPDATE users SET password_hash=? WHERE id=?",new BCryptPasswordEncoder(12).encode(password),uid);auth.logoutAll(uid);
 }
 @Transactional public void verify(String token){
  UUID uid=(UUID)consume(token,"verify").get("user_id");db.update("UPDATE users SET email_verified=true WHERE id=?",uid);
 }
 public List<String> linked(UUID uid){return db.queryForList("SELECT provider FROM academy_identity WHERE user_id=? ORDER BY provider",String.class,uid);}
 @Transactional public String linkTicket(String p,UUID uid){
  entry(p);
  if(linked(uid).contains(p))throw new ResponseStatusException(HttpStatus.CONFLICT,"Provider already linked");
  return ticket("link-"+p,uid,null,120);
 }
 @Transactional public String begin(String p,String browser){return begin(p,browser,null);}
 @Transactional public String begin(String p,String browser,String link){
  String id=entry(p);UUID uid=link==null?null:(UUID)consume(link,"link-"+p).get("user_id");
  String state=ticket("oauth-"+p,uid,hash(browser),600);
  String params=form(Map.of("client_id",id,"redirect_uri",callback(p),"response_type","code","scope",p.equals("google")?"openid email profile":"read:user user:email","state",state));
  return (p.equals("google")?"https://accounts.google.com/o/oauth2/v2/auth":"https://github.com/login/oauth/authorize")+"?"+params;
 }
 @Transactional public String finish(String p,String browser,String state,String code){
  String id=entry(p);if(browser==null||!browser.matches("[A-Za-z0-9_-]{43}")||code==null||code.length()>2000)throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid OAuth callback");
  var data=consume(state,"oauth-"+p);
  if(!MessageDigest.isEqual(hash(browser).getBytes(StandardCharsets.US_ASCII),String.valueOf(data.get("detail")).getBytes(StandardCharsets.US_ASCII)))throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"OAuth browser state did not match");
  var token=request(p.equals("google")?"https://oauth2.googleapis.com/token":"https://github.com/login/oauth/access_token",null,"application/x-www-form-urlencoded",form(Map.of("client_id",id,"client_secret",secret(p),"code",code,"redirect_uri",callback(p),"grant_type","authorization_code"))).path("access_token").asText("");
  if(token.isBlank())throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"OAuth authorization was not completed");
  UUID linking=(UUID)data.get("user_id");
  String expected=linking==null?null:db.queryForObject("SELECT email FROM users WHERE id=? AND email_verified",String.class,linking);
  String subject,email,name;
  if(p.equals("google")){
   var profile=request("https://openidconnect.googleapis.com/v1/userinfo",token,null,null);
   subject=profile.path("sub").asText("");email=profile.path("email_verified").asBoolean(false)?profile.path("email").asText(""):"";name=profile.path("name").asText("Java learner");
  }else{
   var profile=request("https://api.github.com/user",token,null,null);subject=profile.path("id").asText("");name=profile.path("login").asText("Java learner");email="";
   for(JsonNode e:request("https://api.github.com/user/emails",token,null,null)){
    String candidate=e.path("email").asText("").strip().toLowerCase(Locale.ROOT);
    if(e.path("verified").asBoolean(false)&&(expected!=null?expected.equalsIgnoreCase(candidate):e.path("primary").asBoolean(false))){email=candidate;break;}
   }
  }
  email=email.strip().toLowerCase(Locale.ROOT);if(subject.isBlank()||subject.length()>255||email.isBlank()||email.length()>254)throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"A verified provider email is required");
  var found=db.queryForList("SELECT user_id FROM academy_identity WHERE provider=? AND subject=?",p,subject);
  UUID uid;
  if(linking!=null){
   if(!email.equalsIgnoreCase(expected))throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"A verified matching provider email is required");
   if(!found.isEmpty()&&!linking.equals(found.getFirst().get("user_id")))throw new ResponseStatusException(HttpStatus.CONFLICT,"Provider belongs to another account");
   if(found.isEmpty()){
    if(linked(linking).contains(p))throw new ResponseStatusException(HttpStatus.CONFLICT,"Provider already linked");
    if(db.update("INSERT INTO academy_identity(provider,subject,user_id) VALUES(?,?,?) ON CONFLICT DO NOTHING",p,subject,linking)!=1)
     throw new ResponseStatusException(HttpStatus.CONFLICT,"Provider already linked");
   }
   uid=linking;
  }else if(!found.isEmpty())uid=(UUID)found.getFirst().get("user_id");
  else{
   if(db.queryForObject("SELECT count(*) FROM users WHERE email=?",Integer.class,email)>0)throw new ResponseStatusException(HttpStatus.CONFLICT,"Use your existing email account; automatic linking is disabled");
   uid=UUID.randomUUID();
   db.update("INSERT INTO users(id,email,display_name,password_hash,level,email_verified) VALUES(?,?,?,?,?,true)",uid,email,name.substring(0,Math.min(100,name.length())),new BCryptPasswordEncoder(12).encode(randomToken()),"BEGINNER");
   db.update("INSERT INTO academy_identity(provider,subject,user_id) VALUES(?,?,?)",p,subject,uid);
  }
  return ticket("exchange",uid,null,120);
 }
 @Transactional public AuthService.Login exchange(String code){UUID uid=(UUID)consume(code,"exchange").get("user_id");
  var r=db.queryForMap("SELECT email,display_name,level FROM users WHERE id=? AND email_verified",uid);
  return auth.issue(new AuthService.Profile(uid,(String)r.get("email"),(String)r.get("display_name"),(String)r.get("level")));
 }
}
