package com.academy.studio;

import java.util.HashMap;
import java.util.Map;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class JdoodleResponseTest {
    @Test void actualSuccessfulResponse() {
        var body=new HashMap<String,Object>(Map.of("output","Hello, Java Brew!\n21","statusCode",200,
                "memory","38152","cpuTime","0.01","isExecutionSuccess",true,"isCompiled",true));
        body.put("error",null);
        var result=JdoodleResponse.decode(body);
        assertEquals(3,result.id()); assertEquals("Hello, Java Brew!\n21",result.stdout());
    }
    @Test void failedCompileCannotPass() {
        var r=JdoodleResponse.decode(Map.of("statusCode",200,"output","42","isCompiled",false,"isExecutionSuccess",false));
        assertEquals(6,r.id()); assertEquals("42",r.compileOutput()); assertEquals("",r.stdout());
    }
    @Test void failedExecutionCannotPass() {
        var r=JdoodleResponse.decode(Map.of("statusCode",200,"output","42","isCompiled",true,"isExecutionSuccess",false));
        assertEquals(11,r.id()); assertEquals("",r.stdout());
    }
    @Test void http200AloneDoesNotPass() {
        assertEquals(13,JdoodleResponse.decode(Map.of("statusCode",200,"output","42")).id());
    }
    @Test void emptyOutputIsValid() {
        assertEquals(3,JdoodleResponse.decode(Map.of("statusCode",200,"output","","isCompiled",true,"isExecutionSuccess",true)).id());
    }
    @Test void truncationCannotPass() {
        assertEquals(13,JdoodleResponse.decode(Map.of("statusCode",200,"output","x".repeat(20001),"isCompiled",true,"isExecutionSuccess",true)).id());
    }
    @Test void refusesProviderFailure() {
        assertEquals(429,assertThrows(JdoodleResponse.ProviderFailure.class,
                ()->JdoodleResponse.decode(Map.of("statusCode",429,"error","quota"))).status);
    }
    @Test void malformedResponseFailsClosed() {
        assertThrows(JdoodleResponse.ProviderFailure.class,()->JdoodleResponse.decode(Map.of()));
    }
}
