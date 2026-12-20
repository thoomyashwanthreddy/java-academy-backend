#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cat > "$work/ResponseCheck.java" <<'JAVA'
package com.academy.studio;
import java.util.*;
class ResponseCheck {
  static void check(boolean ok) { if(!ok) throw new AssertionError(); }
  public static void main(String[] args) {
    var success=new HashMap<String,Object>(Map.of("output","Hello, Java Brew!\n21","statusCode",200,"memory","38152","cpuTime","0.01","isExecutionSuccess",true,"isCompiled",true));
    success.put("error",null);
    check(JdoodleResponse.decode(success).id()==3);
    check(JdoodleResponse.decode(success).stdout().endsWith("21"));
    check(JdoodleResponse.decode(Map.of("statusCode",200,"output","42","isCompiled",false)).id()==6);
    check(JdoodleResponse.decode(Map.of("statusCode",200,"output","42","isCompiled",true,"isExecutionSuccess",false)).id()==11);
    check(JdoodleResponse.decode(Map.of("statusCode",200,"output","42")).id()==13);
    check(JdoodleResponse.decode(Map.of("statusCode",200,"output","","isCompiled",true,"isExecutionSuccess",true)).id()==3);
    check(JdoodleResponse.decode(Map.of("statusCode",200,"output","x".repeat(20001),"isCompiled",true,"isExecutionSuccess",true)).id()==13);
    try { JdoodleResponse.decode(Map.of("statusCode",429)); throw new AssertionError(); }
    catch(JdoodleResponse.ProviderFailure e) { check(e.status==429); }
    try { JdoodleResponse.decode(Map.of()); throw new AssertionError(); }
    catch(JdoodleResponse.ProviderFailure e) { check(e.status==502); }
    System.out.println("PASS: 9 JDoodle response assertions (observed success fixture, errors, empty output, output limit, unverified and quota).");
  }
}
JAVA
java -m jdk.compiler/com.sun.tools.javac.Main -d "$work" src/main/java/com/academy/studio/JdoodleResponse.java "$work/ResponseCheck.java"
java -cp "$work" com.academy.studio.ResponseCheck
