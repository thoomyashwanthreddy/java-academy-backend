package com.academy.studio;

import java.util.Map;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.test.web.client.MockRestServiceServer;
import org.springframework.web.client.RestClient;
import org.springframework.web.server.ResponseStatusException;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.*;
import static org.springframework.test.web.client.response.MockRestResponseCreators.*;

class JdoodleClientTest {
    private final RunnerProviderBudget budget=mock(RunnerProviderBudget.class);
    private final RestClient.Builder builder=RestClient.builder();
    private final MockRestServiceServer server=MockRestServiceServer.bindTo(builder).build();
    private final JdoodleClient client=new JdoodleClient("test-client","test-secret","8:0,21:5",15,budget,builder.build());
    @Test void sendsOnlyRequiredFieldsAndMapsVerifiedEdition() {
        server.expect(requestTo(JdoodleClient.ENDPOINT)).andExpect(method(HttpMethod.POST))
                .andExpect(content().json("""
                  {"clientId":"test-client","clientSecret":"test-secret","script":"class Main {}",
                   "stdin":"input","language":"java","versionIndex":"5"}
                  """))
                .andRespond(withSuccess("""
                  {"statusCode":200,"output":"42","error":null,"isCompiled":true,"isExecutionSuccess":true}
                  """,MediaType.APPLICATION_JSON));
        assertTrue(RunnerService.matches(client.run("class Main {}","input",21),"42"));
        verify(budget).reserveJdoodle(15);server.verify();
    }
    @Test void unsupportedVersionDoesNotConsumeCredit() {
        assertFalse(client.enabled(25));
        assertThrows(ResponseStatusException.class,()->client.run("class Main {}","",25));
        verifyNoInteractions(budget);server.verify();
    }
    @Test void localBudgetExhaustionDoesNotCallProvider() {
        doThrow(new ResponseStatusException(HttpStatus.TOO_MANY_REQUESTS,"test cap")).when(budget).reserveJdoodle(15);
        assertEquals(429,assertThrows(ResponseStatusException.class,()->client.run("class Main {}","",21)).getStatusCode().value());
        server.verify();
    }
    @Test void remoteQuotaIsPreservedWithoutExposingProviderBody() {
        server.expect(requestTo(JdoodleClient.ENDPOINT)).andRespond(withStatus(HttpStatus.TOO_MANY_REQUESTS).body("test-secret"));
        var e=assertThrows(ResponseStatusException.class,()->client.run("class Main {}","",21));
        assertEquals(429,e.getStatusCode().value());assertFalse(e.getMessage().contains("test-secret"));server.verify();
    }
    @Test void missingCredentialsDisableRuntime() {
        assertFalse(new JdoodleClient("","test-secret","21:5",15,budget,builder.build()).enabled(21));
    }
    @Test void mappingAllowsZeroAndRejectsDuplicates() {
        assertEquals(Map.of(8,0,21,5),JdoodleClient.parseVersions("8:0,21:5"));
        assertThrows(IllegalArgumentException.class,()->JdoodleClient.parseVersions("21:5,21:6"));
        assertThrows(IllegalArgumentException.class,()->JdoodleClient.parseVersions("21:-1"));
    }
    @Test void credentialsAreRedactedFromDiagnostics() {
        server.expect(requestTo(JdoodleClient.ENDPOINT)).andRespond(withSuccess("""
                {"statusCode":200,"output":"test-secret test-client","isCompiled":false,"isExecutionSuccess":false}
                """,MediaType.APPLICATION_JSON));
        var result=client.run("class Main {}","",21);
        assertEquals(6,result.statusId());assertEquals("[REDACTED] [REDACTED]",result.compileOutput());server.verify();
    }
}
