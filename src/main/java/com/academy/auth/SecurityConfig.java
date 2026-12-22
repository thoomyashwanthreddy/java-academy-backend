package com.academy.auth;
import org.springframework.context.annotation.*;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.web.cors.*;
import org.springframework.web.filter.OncePerRequestFilter;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import com.academy.common.UsageLimits;
import org.springframework.web.server.ResponseStatusException;
@Configuration
public class SecurityConfig {
 @Bean UrlBasedCorsConfigurationSource corsConfigurationSource(@Value("${academy.frontend-origin}") String origin){
  CorsConfiguration c=new CorsConfiguration();c.setAllowedOrigins(java.util.Arrays.stream(origin.split(",")).map(String::trim).filter(x->!x.isEmpty()).toList());c.setAllowedMethods(List.of("GET","POST","PUT","DELETE","OPTIONS"));c.setAllowedHeaders(List.of("Authorization","Content-Type"));
  var source=new UrlBasedCorsConfigurationSource();source.registerCorsConfiguration("/**",c);return source;
 }
 @Bean org.springframework.security.core.userdetails.UserDetailsService userDetailsService(){
  return username->{throw new org.springframework.security.core.userdetails.UsernameNotFoundException("Bearer token required");};
 }
 @Bean SecurityFilterChain api(HttpSecurity http,AuthService auth,UsageLimits limits,UrlBasedCorsConfigurationSource corsConfigurationSource)throws Exception{
  OncePerRequestFilter bearer=new OncePerRequestFilter(){
   @Override protected void doFilterInternal(HttpServletRequest request,HttpServletResponse response,FilterChain chain)throws ServletException,IOException{
    String header=request.getHeader("Authorization");
    if(header!=null && header.startsWith("Bearer ")) auth.resolve(header.substring(7)).ifPresent(p->SecurityContextHolder.getContext().setAuthentication(new UsernamePasswordAuthenticationToken(p,null,List.of())));
    var a=SecurityContextHolder.getContext().getAuthentication();
    if(a!=null&&a.getPrincipal() instanceof AuthService.Profile p&&request.getRequestURI().startsWith("/api/v1/account")&&
      (request.getMethod().equals("PUT")||request.getRequestURI().endsWith("/delete"))){
     try{limits.auth("settings:"+p.id(),30);}catch(ResponseStatusException e){response.setStatus(429);response.setContentType("application/json");response.getWriter().write("{\"error\":\"Too many account changes. Try again later.\"}");return;}
    }
    chain.doFilter(request,response);
   }
  };
  return http.cors(c->c.configurationSource(corsConfigurationSource)).csrf(c->c.disable()).httpBasic(c->c.disable()).formLogin(c->c.disable()).logout(c->c.disable()).sessionManagement(s->s.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
    .authorizeHttpRequests(a->a.requestMatchers("/api/v1/auth/v6/identities","/api/v1/auth/v6/oauth/*/link").authenticated().requestMatchers(org.springframework.http.HttpMethod.GET,"/api/v1/public/journal","/api/v1/public/lesson-updates/*","/api/v1/public/runtimes","/api/v1/public/knowledge-check/*","/api/v1/public/learning-content","/api/v1/public/catalog","/api/v1/public/catalog/*","/api/v1/public/search","/api/v1/public/practice","/api/v1/public/practice-bank","/api/v1/public/practice-bank/stats","/api/v1/public/practice-bank/*","/api/v1/practice-bank/*/hint","/api/v1/practice-bank/*/solution","/api/v1/practice/*/solution","/api/v1/public/community","/api/v1/discovery","/api/v1/editions","/api/v1/modules","/api/v1/modules/*/lessons","/api/v1/lessons/*").permitAll().requestMatchers(org.springframework.http.HttpMethod.POST,"/api/v1/internal/editorial/refresh","/api/v1/public/run","/api/v1/public/knowledge-check/*").permitAll().requestMatchers("/api/v1/auth/register","/api/v1/auth/login","/api/v1/auth/v6/**","/actuator/health","/error").permitAll().requestMatchers(org.springframework.http.HttpMethod.GET,"/api/v1/portfolio/*").permitAll().anyRequest().authenticated())
    .exceptionHandling(e->e.authenticationEntryPoint((r,s,x)->{s.setStatus(401);s.setContentType("application/json");s.getWriter().write("{\"error\":\"Sign in required\"}");}))
    .addFilterBefore(bearer,UsernamePasswordAuthenticationFilter.class).build();
 }
}
