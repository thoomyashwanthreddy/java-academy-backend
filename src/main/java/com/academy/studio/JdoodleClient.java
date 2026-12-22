package com.academy.studio;

import java.net.http.HttpClient;
import java.time.Duration;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.client.JdkClientHttpRequestFactory;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.RestClientResponseException;
import org.springframework.web.server.ResponseStatusException;

@Service
public class JdoodleClient {
    static final String ENDPOINT = "https://api.jdoodle.com/v1/execute";
    private final String clientId, secret;
    private final Map<Integer,Integer> versions;
    private final int limit;
    private final RunnerProviderBudget budget;
    private final RestClient http;

    @Autowired
    public JdoodleClient(@Value("${academy.jdoodle-client-id:}") String clientId,
            @Value("${academy.jdoodle-client-secret:}") String secret,
            @Value("${academy.jdoodle-java-version-ids:}") String versionMap,
            @Value("${academy.jdoodle-daily-limit:15}") int limit, RunnerProviderBudget budget) {
        this(clientId, secret, versionMap, limit, budget, createClient());
    }
    // Package-private for mock transport tests; production URL is fixed to the official HTTPS endpoint.
    JdoodleClient(String clientId, String secret, String versionMap, int limit, RunnerProviderBudget budget, RestClient http) {
        this.clientId=clientId; this.secret=secret; this.versions=parseVersions(versionMap);
        if(limit<1 || limit>20) throw new IllegalArgumentException("JDoodle free-plan budget must be 1–20");
        this.limit=limit; this.budget=budget; this.http=http;
    }
    private static RestClient createClient() {
        var factory = new JdkClientHttpRequestFactory(HttpClient.newBuilder()
                .connectTimeout(Duration.ofSeconds(5)).followRedirects(HttpClient.Redirect.NEVER).build());
        factory.setReadTimeout(Duration.ofSeconds(22));
        return RestClient.builder().requestFactory(factory).defaultHeader("User-Agent","JavaBrew/6.2.1").build();
    }
    static Map<Integer,Integer> parseVersions(String versionMap) {
        var result = new HashMap<Integer,Integer>();
        for (String item : versionMap.split(",")) {
            if (item.isBlank()) continue;
            String[] kv = item.trim().split(":", -1);
            if (kv.length!=2) throw new IllegalArgumentException("Invalid JDoodle version map");
            int version=Integer.parseInt(kv[0].trim()), index=Integer.parseInt(kv[1].trim());
            if (!Set.of(8,11,17,21,25,27).contains(version) || index<0 || result.putIfAbsent(version,index)!=null)
                throw new IllegalArgumentException("Invalid or duplicate JDoodle version map");
        }
        return Map.copyOf(result);
    }
    boolean enabled(int version) {
        return !clientId.isBlank() && !secret.isBlank() && versions.containsKey(version);
    }
    int remaining() { return budget.remainingJdoodle(limit); }
    RunnerService.Result run(String source, String stdin, int version) {
        if (!enabled(version)) throw new ResponseStatusException(HttpStatus.SERVICE_UNAVAILABLE, "JDoodle runtime is not configured.");
        budget.reserveJdoodle(limit);
        return runReserved(source,stdin,version);
    }
    void reserveBatch(int units) { budget.reserveJdoodle(limit,units); }
    RunnerService.Result runReserved(String source, String stdin, int version) {
        if (!enabled(version)) throw new ResponseStatusException(HttpStatus.SERVICE_UNAVAILABLE, "JDoodle runtime is not configured.");
        try {
            Map<?,?> response = http.post().uri(ENDPOINT).contentType(MediaType.APPLICATION_JSON)
                .body(Map.of("clientId",clientId,"clientSecret",secret,"script",source,"stdin",stdin,
                        "language","java","versionIndex",String.valueOf(versions.get(version))))
                .retrieve().body(Map.class);
            var result=JdoodleResponse.decode(response);
            return new RunnerService.Result(result.id(),result.description(),safe(result.stdout()),
                    safe(result.stderr()),safe(result.compileOutput()),safe(result.message()));
        } catch (JdoodleResponse.ProviderFailure e) {
            throw providerError(e.status);
        } catch (RestClientResponseException e) {
            throw providerError(e.getStatusCode().value());
        } catch (Exception e) {
            // Never expose provider bodies, credentials, code, or transport exceptions in HTTP errors.
            throw new ResponseStatusException(HttpStatus.BAD_GATEWAY, "JDoodle is temporarily unavailable or timed out.");
        }
    }
    private ResponseStatusException providerError(int status) {
        if (status==429) return new ResponseStatusException(HttpStatus.TOO_MANY_REQUESTS,"JDoodle's daily credits are exhausted. Try again after 23:55 UTC.");
        if (status==401 || status==403) return new ResponseStatusException(HttpStatus.BAD_GATEWAY,"JDoodle rejected the backend credentials or API client. Contact the administrator.");
        return new ResponseStatusException(HttpStatus.BAD_GATEWAY,"JDoodle rejected the execution request.");
    }
    private String safe(String value) {
        String clean=value.replace(secret,"[REDACTED]").replace(clientId,"[REDACTED]");
        return clean.substring(0,Math.min(20000,clean.length()));
    }
}
