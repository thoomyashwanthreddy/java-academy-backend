package com.academy.studio;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.client.RestClient;
import org.springframework.http.client.JdkClientHttpRequestFactory;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.*;
import java.net.http.HttpClient;
import java.time.Duration;
import java.util.*;
import java.util.concurrent.Semaphore;
@Service
public class RunnerService {
 private final JdoodleClient jdoodle; private final String provider;
 private final RestClient http;private final String url,token,language;private final Map<Integer,Integer> languages;private final Semaphore slots=new Semaphore(4);
 public RunnerService(@Value("${academy.judge-url}") String url,@Value("${academy.judge-token}") String token,@Value("${academy.judge-language-id}") String language,@Value("${academy.judge-language-ids:}") String versionMap, @Value("${academy.code-runner-provider:judge0}") String provider, JdoodleClient jdoodle){
  this.provider=provider.trim().toLowerCase(Locale.ROOT);this.jdoodle=jdoodle;if(!Set.of("judge0","jdoodle").contains(this.provider))throw new IllegalArgumentException("Unknown execution provider");
  this.url=url;this.token=token;this.language=language;var ids=new HashMap<Integer,Integer>();if(!language.isBlank())ids.put(21,Integer.parseInt(language));for(String item:versionMap.split(",")){if(item.isBlank())continue;String[] kv=item.strip().split(":");if(kv.length!=2||!Set.of(8,11,17,21,25,27).contains(Integer.parseInt(kv[0]))||Integer.parseInt(kv[1])<=0)throw new IllegalArgumentException("Invalid runner version map");ids.put(Integer.parseInt(kv[0]),Integer.parseInt(kv[1]));}languages=Map.copyOf(ids);
  var factory=new JdkClientHttpRequestFactory(HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(5)).build());factory.setReadTimeout(Duration.ofSeconds(20));
  http=RestClient.builder().requestFactory(factory).build();
 }
 public boolean enabled(){return enabled(21);}
 public boolean enabled(int version){return provider.equals("jdoodle")?jdoodle.enabled(version):!url.isBlank()&&languages.containsKey(version);}
 public String provider(){return provider;}
 public int sharedRemaining(){return provider.equals("jdoodle")?jdoodle.remaining():-1;}
 public void requireEnabled(){requireEnabled(21);}
 public void requireEnabled(int version){if(!enabled(version))throw new ResponseStatusException(HttpStatus.SERVICE_UNAVAILABLE,"Configure a verified "+provider+" runtime for Java "+version+".");}
 public record Result(int statusId,String description,String stdout,String stderr,String compileOutput,String message){}
 public Result run(String source,String stdin){return run(source,stdin,21);}
 public Result run(String source,String stdin,int version){
  requireEnabled(version);
  if(!slots.tryAcquire())throw new ResponseStatusException(HttpStatus.TOO_MANY_REQUESTS,"Runner is busy; retry shortly.");
  try{return runOne(source,stdin,version,false);}finally{slots.release();}
 }
 /** Hold the same admission slot and reserve all vendor credits before invoking a batch. */
 public List<Result> runBatch(String source,List<String> inputs,int version){
  requireEnabled(version);
  if(inputs.isEmpty()||inputs.size()>100)throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid test batch.");
  if(!slots.tryAcquire())throw new ResponseStatusException(HttpStatus.TOO_MANY_REQUESTS,"Runner is busy; retry shortly.");
  try{
   boolean reserved=provider.equals("jdoodle");
   if(reserved)jdoodle.reserveBatch(inputs.size());
   var results=new ArrayList<Result>();
   for(String input:inputs)results.add(runOne(source,input,version,reserved));
   return List.copyOf(results);
  }finally{slots.release();}
 }
 private Result runOne(String source,String stdin,int version,boolean reserved){
  try{
   if(provider.equals("jdoodle"))return reserved?jdoodle.runReserved(source,stdin,version):jdoodle.run(source,stdin,version);
   var req=http.post().uri(url.replaceAll("/+$","")+"/submissions?base64_encoded=false&wait=true&fields=status,stdout,stderr,compile_output,message")
    .contentType(MediaType.APPLICATION_JSON);
   if(!token.isBlank())req.header("X-Auth-Token",token);
   Map<?,?> response=req.body(Map.ofEntries(Map.entry("source_code",source),Map.entry("stdin",stdin),Map.entry("language_id",languages.get(version)),
     Map.entry("cpu_time_limit",2),Map.entry("wall_time_limit",5),Map.entry("memory_limit",256000),Map.entry("max_file_size",1024),
     Map.entry("max_processes_and_or_threads",64),Map.entry("enable_network",false))).retrieve().body(Map.class);
   if(response==null||!(response.get("status") instanceof Map<?,?> status)||!(status.get("id") instanceof Number n))throw new IllegalStateException();
   if(n.intValue()==1||n.intValue()==2)throw new IllegalStateException("Runner must support synchronous wait");
   return new Result(n.intValue(),clip(status.get("description")),clip(response.get("stdout")),clip(response.get("stderr")),clip(response.get("compile_output")),clip(response.get("message")));
  }catch(ResponseStatusException e){throw e;}catch(Exception e){throw new ResponseStatusException(HttpStatus.BAD_GATEWAY,"The isolated runner is unavailable or rejected the request.");}
 }
 private String clip(Object value){if(value==null)return "";String s=value.toString();return s.substring(0,Math.min(s.length(),20000));}
 public static boolean matches(Result actual,String expected){return actual.statusId()==3&&normalize(actual.stdout()).equals(normalize(expected));}
 static String normalize(String value){return value.replace("\r\n","\n").stripTrailing();}
}
