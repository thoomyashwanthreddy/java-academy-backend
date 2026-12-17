# V5.2 release candidate

Use the consolidated V5.2 run/upgrade guide distributed with the archive. Existing notes below are historical V4 context. Migration V11 and new practice bank/roadmap APIs are V5.2. Full live validation is required before public deployment.

# Java Academy Backend v4
Java 21, Spring Boot modular monolith, PostgreSQL, Flyway. The consolidated delivery has `../compose.yaml`, `../docs/V4_RUN_GUIDE.md`, and `../docs/V4_TEST_REPORT.md`. Migrations V1–V8 are unchanged; V9/V10 add edition membership, evolution, original coding challenges, notebook and moderated feed. On upgrades, back up the Flyway-managed DB before running. Never alter deployed migration files.

```bash
export DATABASE_URL=jdbc:postgresql://localhost:5432/academy
export DATABASE_USERNAME=academy
export DATABASE_PASSWORD=YOUR_PASSWORD
export FRONTEND_ORIGIN=http://localhost:3000,http://127.0.0.1:3000
mvn clean verify
mvn spring-boot:run
```

Health: `http://localhost:8080/actuator/health`. Public API: `/api/v1/public/catalog`, `/api/v1/public/catalog/{version}`, `/api/v1/public/practice`, `/api/v1/public/search`, `/api/v1/public/community`. All registered features require a bearer token. AI and Judge0 optional env settings in `../.env.example`; Judge0 must be independently deployed, hardened and language IDs verified. No untrusted source is executed in the backend. Tests: `scripts/v4_smoke.py` against disposable DB, `scripts/v4_provider_smoke.py` only with local fixture providers, `scripts/smoke_test.py` for previous regression flows. See CI. Do not commit credentials.
