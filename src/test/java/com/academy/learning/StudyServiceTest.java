package com.academy.learning;
import org.junit.jupiter.api.Test;
import java.time.LocalDate;
import java.util.Set;
import static org.junit.jupiter.api.Assertions.*;
class StudyServiceTest {
 @Test void consecutiveDays(){var today=LocalDate.of(2026,12,15);assertEquals(2,StudyService.streak(Set.of(today,today.minusDays(1),today.minusDays(3)),today));}
 @Test void yesterdayMaintainsStreakUntilTodayEnds(){var today=LocalDate.of(2026,12,15);assertEquals(2,StudyService.streak(Set.of(today.minusDays(1),today.minusDays(2)),today));}
 @Test void gapResets(){var today=LocalDate.of(2026,12,15);assertEquals(0,StudyService.streak(Set.of(today.minusDays(2)),today));}
 @Test void spacedIntervals(){assertEquals(2,StudyService.intervalDays(1));assertEquals(4,StudyService.intervalDays(2));assertEquals(0,StudyService.intervalDays(3));}
}
