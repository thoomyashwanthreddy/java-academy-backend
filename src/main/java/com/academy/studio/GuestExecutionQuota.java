package com.academy.studio;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HexFormat;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

/** Atomic budget across backend replicas. The proxy address is used as observed by the server,
 * never an untrusted caller-supplied forwarded header. Global cap remains authoritative. */
@Service
public class GuestExecutionQuota {
    private final JdbcTemplate db;
    public GuestExecutionQuota(JdbcTemplate db) { this.db = db; }

    @Transactional
    public void reserve(String remoteAddress, int globalLimit, int addressLimit) {
        db.update("DELETE FROM guest_execution_usage WHERE day < (now() AT TIME ZONE 'UTC')::date - 2");
        consume("global", globalLimit);
        consume("ip:" + hash(remoteAddress), addressLimit);
    }
    private void consume(String bucket, int limit) {
        if (limit < 1 || db.queryForList("""
            INSERT INTO guest_execution_usage(bucket,day,used)
            VALUES (?, (now() AT TIME ZONE 'UTC')::date, 1)
            ON CONFLICT(bucket,day) DO UPDATE SET used=guest_execution_usage.used+1
            WHERE guest_execution_usage.used < ?
            RETURNING used
            """, Integer.class, bucket, limit).isEmpty()) {
            throw new ResponseStatusException(HttpStatus.TOO_MANY_REQUESTS,
                "Guest execution budget reached. Sign in or return tomorrow (UTC).");
        }
    }
    static String hash(String value) {
        try {
            return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256")
                .digest(value.getBytes(StandardCharsets.UTF_8)));
        } catch (NoSuchAlgorithmException e) { throw new IllegalStateException(e); }
    }
}
