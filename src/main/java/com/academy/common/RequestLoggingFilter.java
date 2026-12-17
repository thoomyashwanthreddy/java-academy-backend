package com.academy.common;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;
import org.springframework.web.servlet.HandlerMapping;
import org.slf4j.*;
import java.io.IOException;
import java.util.UUID;
@Component
public class RequestLoggingFilter extends OncePerRequestFilter {
 private static final Logger log=LoggerFactory.getLogger(RequestLoggingFilter.class);
 @Override protected void doFilterInternal(HttpServletRequest req,HttpServletResponse res,FilterChain chain)throws ServletException,IOException{
  String trace=UUID.randomUUID().toString();long started=System.nanoTime();res.setHeader("X-Request-ID",trace);
  try{
   // Limit obvious oversized requests at app ingress; a reverse proxy must also bound chunked bodies.
   if(req.getContentLengthLong()>2_000_000){res.sendError(413);return;}
   chain.doFilter(req,res);
  }finally{
   Object pattern=req.getAttribute(HandlerMapping.BEST_MATCHING_PATTERN_ATTRIBUTE);
   if(!req.getRequestURI().equals("/actuator/health"))log.info("request_id={} method={} route={} status={} duration_ms={}",trace,req.getMethod(),pattern==null?"unmatched":pattern,res.getStatus(),(System.nanoTime()-started)/1_000_000);
  }
 }
}
