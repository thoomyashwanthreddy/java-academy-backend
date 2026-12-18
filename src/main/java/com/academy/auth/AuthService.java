package com.academy.auth;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;
import java.security.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
@Service
public class AuthService {
 private final JdbcTemplate db;
 private final BCryptPasswordEncoder encoder=new BCryptPasswordEncoder(12);
 private final String dummy=encoder.encode("not-a-real-account-secret");
 private final SecureRandom random=new SecureRandom();
 public AuthService(JdbcTemplate db){this.db=db;}
 public record Profile(UUID id,String email,String displayName,String level){}
 public record Login(String token, Profile user){}
 @Transactional public UUID registerPending(String email,String name,String password,String level){
  email=email.trim().toLowerCase(Locale.ROOT);
  if(password.getBytes(StandardCharsets.UTF_8).length>72) throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Password must be at most 72 UTF-8 bytes.");
  if(!Set.of("BEGINNER","EXPERIENCED").contains(level)) throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid experience level.");
  UUID id=UUID.randomUUID();
  try {db.update("INSERT INTO users(id,email,display_name,password_hash,level) VALUES(?,?,?,?,?)",id,email,name.trim(),encoder.encode(password),level);}
  catch(DuplicateKeyException e){throw new ResponseStatusException(HttpStatus.CONFLICT,"Email already registered.");}
  return id;
 }
 @Transactional public Login login(String email,String password){
  var rows=db.queryForList("SELECT id,email,display_name,password_hash,level,email_verified FROM users WHERE email=?",email.trim().toLowerCase(Locale.ROOT));
  if(password.getBytes(StandardCharsets.UTF_8).length>72 || !encoder.matches(password,rows.isEmpty()?dummy:(String)rows.getFirst().get("password_hash")) || rows.isEmpty())
   throw new ResponseStatusException(HttpStatus.UNAUTHORIZED,"Invalid email or password.");
  var r=rows.getFirst(); if(!Boolean.TRUE.equals(r.get("email_verified")))throw new ResponseStatusException(HttpStatus.FORBIDDEN,"Verify your email before signing in."); return issue(new Profile((UUID)r.get("id"),(String)r.get("email"),(String)r.get("display_name"),(String)r.get("level")));
 }
 public Login issue(Profile p){
  byte[] bytes=new byte[32];random.nextBytes(bytes);
  String token=Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
  db.update("DELETE FROM sessions WHERE expires_at<=now()");
  db.update("INSERT INTO sessions(token_hash,user_id,expires_at) VALUES(?,?,now()+interval '24 hours')",hash(token),p.id());
  return new Login(token,p);
 }
 public Optional<Profile> resolve(String token){
  if(token==null || token.length()!=43)return Optional.empty();
  return db.query("SELECT u.id,u.email,u.display_name,u.level FROM users u JOIN sessions s ON s.user_id=u.id WHERE s.token_hash=? AND s.expires_at>now()",
   (rs,n)->new Profile(rs.getObject("id",UUID.class),rs.getString("email"),rs.getString("display_name"),rs.getString("level")),hash(token)).stream().findFirst();
 }
 public void logout(String token){db.update("DELETE FROM sessions WHERE token_hash=?",hash(token));}
 public void verifyPassword(UUID id,String password){
  String hash=db.queryForObject("SELECT password_hash FROM users WHERE id=?",String.class,id);
  if(password==null||password.getBytes(StandardCharsets.UTF_8).length>72||!encoder.matches(password,hash))
    throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Current password is incorrect.");
 }
 @Transactional public void changePassword(UUID id,String current,String next){
  db.queryForObject("SELECT id FROM users WHERE id=? FOR UPDATE",UUID.class,id);
  verifyPassword(id,current);
  if(next.getBytes(StandardCharsets.UTF_8).length>72)throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Password must be at most 72 UTF-8 bytes.");
  db.update("UPDATE users SET password_hash=? WHERE id=?",encoder.encode(next),id);
  logoutAll(id);
 }
 public void logoutAll(UUID id){db.update("DELETE FROM sessions WHERE user_id=?",id);}
 private String hash(String token){try{return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(token.getBytes(StandardCharsets.UTF_8)));}catch(NoSuchAlgorithmException e){throw new IllegalStateException(e);}}
}
