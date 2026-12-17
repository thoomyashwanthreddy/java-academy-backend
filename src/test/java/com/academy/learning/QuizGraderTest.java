package com.academy.learning;
import java.util.List;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;
class QuizGraderTest {
 @Test void scoresCorrectly(){assertEquals(67,QuizGrader.score(List.of(0,1,2),List.of(0,3,2)));}
 @Test void rejectsIncomplete(){assertThrows(IllegalArgumentException.class,()->QuizGrader.score(List.of(0,1),List.of(0)));}
 @Test void rejectsInvalid(){assertThrows(IllegalArgumentException.class,()->QuizGrader.score(List.of(1),List.of(4)));}
}
