package com.academy.editorial;
import com.academy.auth.AuthService.Profile;
import com.academy.common.UsageLimits;
import com.academy.discovery.ContentRefreshJob;
import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import java.util.*;

@RestController @RequestMapping("/api/v1")
public class EditorialController {
 private final EditorialService service;
 private final ContentRefreshJob refresh;
 private final UsageLimits limits;
 private final String reviewerId,jobSecret;
 private final boolean enabled;
 public EditorialController(EditorialService service,ContentRefreshJob refresh,UsageLimits limits,
  @Value("${academy.editorial-reviewer-id:}") String reviewerId,@Value("${academy.editorial-job-secret:}") String jobSecret,
  @Value("${academy.content-bot-enabled:false}") boolean enabled){
  this.service=service;this.refresh=refresh;this.limits=limits;this.reviewerId=reviewerId;this.jobSecret=jobSecret;this.enabled=enabled;
 }
 private void requireReviewer(Profile u){
  if(u==null||!EditorialPolicy.reviewer(reviewerId,u.id()))throw new ResponseStatusException(HttpStatus.FORBIDDEN,"Editorial access is limited to the configured reviewer.");
 }
 @GetMapping("/public/journal") public ResponseEntity<List<Map<String,Object>>> publicJournal(){
  return ResponseEntity.ok().cacheControl(CacheControl.noStore()).body(service.published());
 }
 @GetMapping("/editorial/queue") public ResponseEntity<List<Map<String,Object>>> queue(@AuthenticationPrincipal Profile u){
  requireReviewer(u);return ResponseEntity.ok().cacheControl(CacheControl.noStore()).body(service.queue());
 }
 @PostMapping("/editorial/import") public Map<String,Integer> importDrafts(@AuthenticationPrincipal Profile u){
  requireReviewer(u);limits.auth("editorial:"+u.id(),20);return Map.of("created",service.draftNew());
 }
 public record Decision(@NotNull @Min(1) Integer revision,@NotBlank @Pattern(regexp="PUBLISH|REJECT|RETRACT") String action,@Size(max=240) String title,@Size(max=12000) String body){}
 @PostMapping("/editorial/{id}/review") public Map<String,Object> review(@AuthenticationPrincipal Profile u,@PathVariable long id,@Valid @RequestBody Decision decision){
  requireReviewer(u);limits.auth("editorial:"+u.id(),20);
  return service.review(id,decision.revision(),decision.action(),decision.title(),decision.body(),u.id());
 }
 @PostMapping("/internal/editorial/refresh") public Map<String,Integer> refresh(@RequestHeader(value="X-Editorial-Job",required=false) String supplied){
  if(!EditorialPolicy.validSecret(jobSecret,supplied))throw new ResponseStatusException(HttpStatus.FORBIDDEN,"Job not authorized");
  if(!enabled)throw new ResponseStatusException(HttpStatus.SERVICE_UNAVAILABLE,"Source refresh disabled");
  limits.auth("editorial-job",4);
  refresh.refresh();return Map.of("created",service.draftNew());
 }
}
