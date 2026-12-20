package com.academy.studio;

import java.util.Map;

/** JDoodle's HTTP/request success is not evidence of program success. */
final class JdoodleResponse {
    private JdoodleResponse() {}
    record Outcome(int id, String description, String stdout, String stderr, String compileOutput, String message) {}
    static final class ProviderFailure extends RuntimeException {
        final int status;
        ProviderFailure(int status) { this.status = status; }
    }
    static Outcome decode(Map<?, ?> body) {
        if (body == null || !(body.get("statusCode") instanceof Number status)) throw new ProviderFailure(502);
        if (status.intValue() != 200) throw new ProviderFailure(status.intValue());
        String output = body.get("output") instanceof String value ? value : "";
        String error = body.get("error") instanceof String value ? value : "";
        String diagnostics = output.isBlank() ? error : output;
        if (Boolean.FALSE.equals(body.get("isCompiled")))
            return new Outcome(6, "Compilation error", "", "", diagnostics, "");
        if (Boolean.FALSE.equals(body.get("isExecutionSuccess")))
            return new Outcome(11, "Execution failed", "", diagnostics, "", "");
        if (Boolean.TRUE.equals(body.get("isCompiled")) && Boolean.TRUE.equals(body.get("isExecutionSuccess"))
                && body.get("output") instanceof String && body.get("error") == null) {
            if (output.length() > 20000) return new Outcome(13, "Output limit exceeded", "", "", "", "Output exceeded the supported display limit.");
            return new Outcome(3, "Execution successful", output, "", "", "");
        }
        // Older or incomplete provider responses cannot safely be used for auto-grading.
        return new Outcome(13, "Execution outcome unverified", "", diagnostics, "",
                "The provider did not confirm successful compilation and execution; no credit awarded.");
    }
}
