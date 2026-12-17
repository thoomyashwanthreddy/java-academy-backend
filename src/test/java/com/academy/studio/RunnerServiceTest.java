package com.academy.studio;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;
class RunnerServiceTest {
 @Test void acceptedOutputMatchesIgnoringTrailingWhitespace(){assertTrue(RunnerService.matches(new RunnerService.Result(3,"Accepted","42\r\n","","",""),"42"));}
 @Test void compileFailureNeverPasses(){assertFalse(RunnerService.matches(new RunnerService.Result(6,"Compilation Error","42","","",""),"42"));}
 @Test void incorrectOutputRejected(){assertFalse(RunnerService.matches(new RunnerService.Result(3,"Accepted","41","","",""),"42"));}
 @Test void internalWhitespaceIsPreserved(){assertFalse(RunnerService.matches(new RunnerService.Result(3,"Accepted","a b","","",""),"ab"));}
}
