package com.academy.v6;
import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.Resource;
import org.springframework.http.CacheControl;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.time.Duration;

/** Only build-generated authored material. Never reads learner state or coding tests. */
@RestController
@RequestMapping("/api/v1/public")
public class PublicLearningController {
 @GetMapping("/learning-content")
 public ResponseEntity<Resource> content() {
  return ResponseEntity.ok().cacheControl(CacheControl.maxAge(Duration.ofMinutes(5)).cachePublic())
    .contentType(MediaType.APPLICATION_JSON)
    .body(new ClassPathResource("academy/public-v61.json"));
 }
}
