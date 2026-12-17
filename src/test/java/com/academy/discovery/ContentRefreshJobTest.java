package com.academy.discovery;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;
class ContentRefreshJobTest {
 @Test void productionOnlyUsesAllowlistedProvider(){
  assertEquals("https://api.github.com",ContentRefreshJob.checkedBase("https://api.github.com","https://api.github.com",false));
  assertThrows(IllegalArgumentException.class,()->ContentRefreshJob.checkedBase("http://127.0.0.1:19090","https://api.github.com",false));
  assertThrows(IllegalArgumentException.class,()->ContentRefreshJob.checkedBase("https://api.github.com.evil.example","https://api.github.com",false));
 }
 @Test void onlyExplicitTestModePermitsLoopback(){
  assertEquals("http://127.0.0.1:19090",ContentRefreshJob.checkedBase("http://127.0.0.1:19090","https://api.github.com",true));
  assertThrows(IllegalArgumentException.class,()->ContentRefreshJob.checkedBase("http://127.0.0.1@evil.example","https://api.github.com",true));
  assertThrows(IllegalArgumentException.class,()->ContentRefreshJob.checkedBase("http://127.0.0.1:19090?key=foo","https://api.github.com",true));
 }
}
