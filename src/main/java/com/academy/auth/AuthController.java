package com.academy.auth;
import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import java.util.Map;
import com.academy.common.UsageLimits;
import jakarta.servlet.http.HttpServletRequest;
@RestController @RequestMapping("/api/v1/auth")
public class AuthController {
 private final AuthService auth; private final UsageLimits limits; private final AuthV6Service v6;
 public AuthController(AuthService auth,UsageLimits limits,AuthV6Service v6){this.auth=auth;this.limits=limits;this.v6=v6;}
 record Registration(@NotBlank @Email @Size(max=254) String email,@NotBlank @Size(max=100) String displayName,
  @NotBlank @Size(min=10,max=72) String password,@NotBlank String level){}
 record Credentials(@NotBlank @Email @Size(max=254) String email,@NotBlank @Size(max=72) String password){}
 @PostMapping("/register") Map<String,Boolean> register(@Valid @RequestBody Registration r,HttpServletRequest h){limits.auth("register:"+h.getRemoteAddr(),25);v6.register(r.email(),r.displayName(),r.password(),r.level());return Map.of("verificationRequired",true);}
 @PostMapping("/login") AuthService.Login login(@Valid @RequestBody Credentials c,HttpServletRequest h){limits.auth("login:"+h.getRemoteAddr(),50);limits.auth("login:"+c.email().trim().toLowerCase(java.util.Locale.ROOT),10);return auth.login(c.email(),c.password());}
 @GetMapping("/me") AuthService.Profile me(@AuthenticationPrincipal AuthService.Profile user){return user;}
 @PostMapping("/logout") Map<String,Boolean> logout(@RequestHeader("Authorization") String header){auth.logout(header.substring(7));return Map.of("ok",true);}
}
