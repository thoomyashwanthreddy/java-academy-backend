package com.academy.studio;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/v1/public")
public class GuestExecutionController {
    private static final List<Integer> EDITIONS = List.of(8,11,17,21,25,27);
    private final RunnerService runner;
    private final GuestExecutionQuota quota;
    private final boolean enabled;
    private final int globalLimit, addressLimit;

    public GuestExecutionController(RunnerService runner, GuestExecutionQuota quota,
            @Value("${academy.guest-run-enabled:false}") boolean enabled,
            @Value("${academy.guest-run-global-limit:100}") int globalLimit,
            @Value("${academy.guest-run-address-limit:5}") int addressLimit) {
        this.runner = runner; this.quota = quota; this.enabled = enabled;
        if (globalLimit < 1 || globalLimit > 10000 || addressLimit < 1 || addressLimit > globalLimit)
            throw new IllegalArgumentException("Invalid guest execution quotas");
        this.globalLimit = globalLimit; this.addressLimit = addressLimit;
    }
    @GetMapping("/runtimes")
    public List<Map<String,Object>> runtimes() {
        int remaining=runner.sharedRemaining();
        return EDITIONS.stream().map(v -> Map.<String,Object>of(
            "version",v,"enabled",runner.enabled(v),"guestEnabled",enabled && runner.enabled(v),
            "provider",runner.provider(),"sharedRemaining",remaining)).toList();
    }
    public record Run(@NotBlank @Size(max=10000) String source,
                      @NotNull @Size(max=2000) String stdin,
                      @NotNull Integer version) {}
    @PostMapping("/run")
    public Map<String,Object> run(@Valid @RequestBody Run request, HttpServletRequest http) {
        if (!enabled) throw new ResponseStatusException(HttpStatus.SERVICE_UNAVAILABLE,
            "Guest execution is disabled. Sign in to use a configured runner.");
        if (!EDITIONS.contains(request.version())) throw new ResponseStatusException(HttpStatus.BAD_REQUEST,"Unsupported Java edition");
        runner.requireEnabled(request.version());
        quota.reserve(http.getRemoteAddr(), globalLimit, addressLimit);
        var r = runner.run(request.source(),request.stdin(),request.version());
        return Map.of("status",Map.of("id",r.statusId(),"description",r.description()),
            "stdout",r.stdout(),"stderr",r.stderr(),"compile_output",r.compileOutput(),"message",r.message());
    }
}
