package com.academy.studio;

import java.util.List;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.server.ResponseStatusException;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;
import static org.mockito.ArgumentMatchers.*;

class RunnerProviderBudgetTest {
    @Test void reserveRejectsWhenAtomicInsertReturnsNoRow() {
        JdbcTemplate db=mock(JdbcTemplate.class);
        when(db.queryForList(anyString(),eq(Integer.class),eq(15))).thenReturn(List.of());
        var e=assertThrows(ResponseStatusException.class,()->new RunnerProviderBudget(db).reserveJdoodle(15));
        assertEquals(HttpStatus.TOO_MANY_REQUESTS,e.getStatusCode());
    }
    @Test void batchReservesAllCreditsOrNone() {
        JdbcTemplate db=mock(JdbcTemplate.class);
        when(db.queryForList(anyString(),eq(Integer.class),eq(4),eq(15))).thenReturn(List.of(14));
        new RunnerProviderBudget(db).reserveJdoodle(15,4);
        verify(db).queryForList(contains("used+excluded.used"),eq(Integer.class),eq(4),eq(15));
        assertThrows(ResponseStatusException.class,()->new RunnerProviderBudget(db).reserveJdoodle(3,4));
    }
    @Test void remainingNeverBelowZero() {
        JdbcTemplate db=mock(JdbcTemplate.class);
        when(db.queryForObject(anyString(),eq(Integer.class))).thenReturn(20);
        assertEquals(0,new RunnerProviderBudget(db).remainingJdoodle(15));
    }
}
