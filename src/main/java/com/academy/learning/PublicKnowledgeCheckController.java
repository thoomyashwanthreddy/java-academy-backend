package com.academy.learning;

import com.academy.auth.AuthService.Profile;
import jakarta.validation.Valid;
import java.util.*;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

/** Public assessment questions, guest stateless grading, authenticated existing learning history. */
@RestController
@RequestMapping("/api/v1/public/knowledge-check")
public class PublicKnowledgeCheckController {
    private final JdbcTemplate db;
    private final LearningController learning;
    public PublicKnowledgeCheckController(JdbcTemplate db, LearningController learning) {
        this.db=db; this.learning=learning;
    }
    private UUID lesson(String slug) {
        if (!slug.matches("[a-z0-9-]{1,100}")) throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Invalid topic");
        var ids=db.queryForList("""
            SELECT l.id FROM lessons l WHERE l.slug=? AND EXISTS (
              SELECT 1 FROM edition_lessons_v52 el JOIN java_editions e ON e.version=el.version
              WHERE el.lesson_id=l.id AND e.status='AVAILABLE')
            """,UUID.class,slug);
        if(ids.isEmpty()) throw new ResponseStatusException(HttpStatus.NOT_FOUND,"Topic not published");
        return ids.getFirst();
    }
    @GetMapping("/{slug}")
    public List<Map<String,Object>> questions(@PathVariable String slug) {
        return learning.quiz(lesson(slug));
    }
    @PostMapping("/{slug}")
    public Map<String,Object> grade(@PathVariable String slug, @Valid @RequestBody LearningController.Attempt attempt,
                                   @AuthenticationPrincipal Profile user) {
        UUID id=lesson(slug);
        if(user!=null) return learning.submit(id,user,attempt);
        var rows=db.queryForList("SELECT correct_option,explanation FROM questions WHERE lesson_id=? ORDER BY sort_order",id);
        var correct=rows.stream().map(r->((Number)r.get("correct_option")).intValue()).toList();
        int score;
        try { score=QuizGrader.score(correct,attempt.answers()); }
        catch(IllegalArgumentException e) { throw new ResponseStatusException(HttpStatus.BAD_REQUEST,e.getMessage()); }
        return Map.of("score",score,"feedback",rows.stream().map(r->Map.of("correctOption",r.get("correct_option"),"explanation",r.get("explanation"))).toList());
    }
}
