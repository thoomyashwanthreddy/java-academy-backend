# Java Academy backend v6.0.1
Java 21 Spring Boot modular monolith and Flyway migrations. Use existing verified datasource credentials with SSL for Neon or Docker Compose for disposable local testing. V1–V11 unchanged from observed Neon checksums, V12 workspace/identity, V13 six extra DSA coding exercises. Mail/OAuth/runner/AI optional server-only configurations.
```bash
mvn -B verify
mvn spring-boot:run
```
Read V6_RELEASE_AND_DEPLOYMENT.md before deployment; CI smoke script is for disposable PostgreSQL only. No direct live DB writes were made.
