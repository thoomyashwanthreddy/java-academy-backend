package com.academy.editorial;
import org.junit.jupiter.api.Test;
import java.util.UUID;
import static org.junit.jupiter.api.Assertions.*;
class EditorialPolicyTest {
 @Test void sourceBoundary(){
  String repo="spring-projects/spring-boot";
  assertTrue(EditorialPolicy.sourceAllowed(repo,"123","https://github.com/"+repo+"/releases/tag/v4.0"));
  assertFalse(EditorialPolicy.sourceAllowed(repo,"123","https://github.com.evil.test/"+repo+"/releases/tag/v4.0"));
  assertFalse(EditorialPolicy.sourceAllowed(repo,"123","https://github.com@evil.test/"+repo+"/releases/tag/v4.0"));
  assertFalse(EditorialPolicy.sourceAllowed(repo,"123","https://github.com/other/project/releases/tag/v1"));
  assertFalse(EditorialPolicy.sourceAllowed(repo,"123","https://github.com/"+repo+"/releases/tag/v1?x=1"));
 }
 @Test void permissionsAndTransitions(){
  UUID u=UUID.randomUUID();assertTrue(EditorialPolicy.reviewer(u.toString(),u));assertFalse(EditorialPolicy.reviewer("",u));
  assertFalse(EditorialPolicy.reviewer(UUID.randomUUID().toString(),u));assertFalse(EditorialPolicy.validSecret("short","short"));
  String secret="long-enough-test-only-1234567890123456";
  assertTrue(EditorialPolicy.validSecret(secret,secret));assertFalse(EditorialPolicy.validSecret(secret,"wrong"));
  assertTrue(EditorialPolicy.transition("DRAFT","PUBLISH"));assertFalse(EditorialPolicy.transition("REJECTED","PUBLISH"));
  assertTrue(EditorialPolicy.transition("DRAFT","SAVE_DRAFT"));assertTrue(EditorialPolicy.transition("PUBLISHED","CORRECT"));assertFalse(EditorialPolicy.transition("DRAFT","CORRECT"));assertFalse(EditorialPolicy.transition("PUBLISHED","SAVE_DRAFT"));
  assertTrue(EditorialPolicy.transition("PUBLISHED","RETRACT"));assertFalse(EditorialPolicy.transition("DRAFT","RETRACT"));
 }
}
