package com.academy.editorial;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Set;
import java.util.UUID;

/** Pure trust decisions; never accepts arbitrary source URLs or credentials from the browser. */
public final class EditorialPolicy {
 private EditorialPolicy(){}
 private static final Set<String> SOURCES=Set.of("adoptium/temurin21-binaries","spring-projects/spring-boot","hibernate/hibernate-orm","apache/kafka","gradle/gradle","adoptium/temurin25-binaries","adoptium/temurin17-binaries","adoptium/temurin11-binaries","adoptium/temurin8-binaries","apache/maven","junit-team/junit5");
 public static boolean sourceAllowed(String source,String externalId,String raw){
  if(source==null||!SOURCES.contains(source)||externalId==null||!externalId.matches("[0-9]{1,25}")||raw==null||raw.length()>1000)return false;
  try {
   URI u=URI.create(raw);
   return "https".equals(u.getScheme())&&"github.com".equals(u.getHost())&&u.getPort()==-1&&u.getUserInfo()==null&&u.getQuery()==null&&u.getFragment()==null&&u.getPath().startsWith("/"+source+"/releases/tag/")&&u.getPath().length()>("/"+source+"/releases/tag/").length()&&!u.getPath().contains("..");
  }catch(IllegalArgumentException e){return false;}
 }
 public static boolean reviewer(String configured,UUID user){
  if(user==null||configured==null||configured.isBlank())return false;
  try{return UUID.fromString(configured.trim()).equals(user);}catch(IllegalArgumentException e){return false;}
 }
 public static boolean validSecret(String configured,String presented){
  return configured!=null&&configured.length()>=32&&presented!=null&&presented.length()<=512&&MessageDigest.isEqual(configured.getBytes(StandardCharsets.UTF_8),presented.getBytes(StandardCharsets.UTF_8));
 }
 public static boolean transition(String current,String action){
  return switch(action){case "PUBLISH","REJECT","SAVE_DRAFT"->"DRAFT".equals(current);case "RETRACT","CORRECT"->"PUBLISHED".equals(current);default->false;};
 }
}
