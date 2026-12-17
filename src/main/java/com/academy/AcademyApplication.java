package com.academy;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
@SpringBootApplication
@org.springframework.scheduling.annotation.EnableScheduling
public class AcademyApplication {
  public static void main(String[] args) { SpringApplication.run(AcademyApplication.class,args); }
}
