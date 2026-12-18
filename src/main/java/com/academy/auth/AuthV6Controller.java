package com.academy.auth;
import java.net.URI;
import java.time.Duration;
import java.util.Map;

import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseCookie;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CookieValue;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.academy.common.UsageLimits;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
@RestController @RequestMapping("/api/v1/auth/v6")
public class AuthV6Controller {
 private final AuthV6Service svc;private final UsageLimits limits;
 public AuthV6Controller(AuthV6Service svc,UsageLimits limits){this.svc=svc;this.limits=limits;}
 record Ticket(@NotBlank @Size(max=43) String ticket){}
record Email(
    @NotBlank
    @jakarta.validation.constraints.Email
    @Size(max = 254)
    String email
) {}
 @GetMapping("/providers") Map<String,Boolean> providers(){return svc.providers();}
 @PostMapping("/verify") Map<String,Boolean> verify(@Valid @RequestBody Ticket t,HttpServletRequest h){limits.auth("verify:"+h.getRemoteAddr(),30);svc.verify(t.ticket());return Map.of("ok",true);}
 @PostMapping("/resend") Map<String,Boolean> resend(@Valid @RequestBody Email e,HttpServletRequest h){limits.auth("resend-ip:"+h.getRemoteAddr(),15);limits.auth("resend-email:"+e.email().toLowerCase(java.util.Locale.ROOT),4);svc.resend(e.email());return Map.of("ok",true);}
 record Reset(@NotBlank @Size(max=43) String ticket,@NotBlank @Size(min=10,max=72) String password){}
 @PostMapping("/forgot") Map<String,Boolean> forgot(@Valid @RequestBody Email e,HttpServletRequest h){limits.auth("forgot-ip:"+h.getRemoteAddr(),15);limits.auth("forgot-email:"+e.email().toLowerCase(java.util.Locale.ROOT),4);svc.requestReset(e.email());return Map.of("ok",true);}
 @PostMapping("/reset") Map<String,Boolean> reset(@Valid @RequestBody Reset r,HttpServletRequest h){limits.auth("reset:"+h.getRemoteAddr(),20);svc.resetPassword(r.ticket(),r.password());return Map.of("ok",true);}
 @PostMapping("/exchange") AuthService.Login exchange(@Valid @RequestBody Ticket t,HttpServletRequest h){limits.auth("exchange:"+h.getRemoteAddr(),30);return svc.exchange(t.ticket());}
 @GetMapping("/oauth/{provider}/start") ResponseEntity<Void> begin(@PathVariable String provider,HttpServletRequest h){
  limits.auth("oauth-start:"+h.getRemoteAddr(),30);String browser=svc.randomToken();String target=svc.begin(provider,browser);
  var cookie=ResponseCookie.from("academy_oauth_browser",browser).httpOnly(true).secure(svc.callback(provider).startsWith("https://")).sameSite("Lax").path("/api/v1/auth/v6/oauth").maxAge(Duration.ofMinutes(10)).build();
  return ResponseEntity.status(HttpStatus.SEE_OTHER).header(HttpHeaders.SET_COOKIE,cookie.toString()).location(URI.create(target)).build();
 }
 @GetMapping("/oauth/{provider}/callback") ResponseEntity<Void> callback(@PathVariable String provider,@CookieValue(name="academy_oauth_browser",required=false) String browser,@RequestParam(required=false) String state,@RequestParam(required=false) String code){
  String target;try{target=svc.frontend()+"/#oauth-complete/"+svc.finish(provider,browser,state,code);}catch(Exception e){target=svc.frontend()+"/#oauth-failed";}
  var expired=ResponseCookie.from("academy_oauth_browser","").httpOnly(true).secure(svc.callback(provider).startsWith("https://")).sameSite("Lax").path("/api/v1/auth/v6/oauth").maxAge(0).build();
  return ResponseEntity.status(HttpStatus.SEE_OTHER).header(HttpHeaders.SET_COOKIE,expired.toString()).location(URI.create(target)).build();
 }
}
