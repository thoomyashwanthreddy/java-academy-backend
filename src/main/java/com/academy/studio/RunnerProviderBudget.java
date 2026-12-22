package com.academy.studio;

import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

/** Shared conservative request budget; a failed outbound request is not refunded. */
@Service
public class RunnerProviderBudget {
    private static final String DAY = "((now() AT TIME ZONE 'UTC') + interval '5 minutes')::date";
    private final JdbcTemplate db;
    public RunnerProviderBudget(JdbcTemplate db) { this.db = db; }

    @Transactional(propagation = Propagation.REQUIRES_NEW)
    public void reserveJdoodle(int limit) {
        var rows = db.queryForList("""
            INSERT INTO runner_provider_usage(provider, credit_day, used)
            VALUES ('jdoodle', %s, 1)
            ON CONFLICT(provider, credit_day) DO UPDATE SET used=runner_provider_usage.used+1
            WHERE runner_provider_usage.used < ? RETURNING used
            """.formatted(DAY), Integer.class, limit);
        if (rows.isEmpty()) throw new ResponseStatusException(HttpStatus.TOO_MANY_REQUESTS,
                "Java Brew's shared JDoodle budget is exhausted. Try again after 23:55 UTC.");
    }
    /** Reserve the entire submission atomically before any external test runs. */
    @Transactional(propagation = Propagation.REQUIRES_NEW)
    public void reserveJdoodle(int limit, int units) {
        if (units < 1 || units > limit) throw new ResponseStatusException(HttpStatus.TOO_MANY_REQUESTS,"Not enough shared JDoodle credits for this submission.");
        var rows = db.queryForList("""
            INSERT INTO runner_provider_usage(provider, credit_day, used)
            VALUES ('jdoodle', %s, ?)
            ON CONFLICT(provider, credit_day) DO UPDATE SET used=runner_provider_usage.used+excluded.used
            WHERE runner_provider_usage.used+excluded.used <= ? RETURNING used
            """.formatted(DAY), Integer.class, units, limit);
        if (rows.isEmpty()) throw new ResponseStatusException(HttpStatus.TOO_MANY_REQUESTS,"Not enough shared JDoodle credits for this submission.");
    }
    public int remainingJdoodle(int limit) {
        int used = db.queryForObject("""
            SELECT coalesce((SELECT used FROM runner_provider_usage
                WHERE provider='jdoodle' AND credit_day=%s),0)
            """.formatted(DAY), Integer.class);
        return Math.max(0, limit - used);
    }
}
