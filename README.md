# Java Brew 7.0.1 — V7 consolidated release

**Start here:** [JAVA_BREW_V7_0_1_DEPLOYMENT.md](JAVA_BREW_V7_0_1_DEPLOYMENT.md). Current release adds 38 applied masterclasses, 3 source capstones, 18 independently tested new Java problems, private feedback, curriculum approvals and safer shared execution budgets. Keep existing learner data; V21 and V22 are additive. Actual CI and staging gates are required before production. Previous release notes below are historical.

# Java Brew — backend 6.2.0
Java 21 / Spring Boot modular monolith / PostgreSQL / Flyway. Repository name remains java-academy-backend.

Read [V61_RELEASE_AND_DEPLOYMENT.md](V61_RELEASE_AND_DEPLOYMENT.md) and [V61_TEST_REPORT.md](V61_TEST_REPORT.md). Use the combined package's Compose file for local full-stack testing. All V1–V13 migrations are unchanged; V14 is forward-only publication status. Run Maven verify and the CI integration workflow before deployment.

## v6.2 release
See [the v6.2 deployment guide](V62_RELEASE_AND_DEPLOYMENT.md) and [verification report](V62_TEST_REPORT.md). Historical release directions are not current.

## v6.2.1 managed execution
JDoodle is supported alongside Judge0. See V621_JDOODLE_DEPLOYMENT.md (root: docs/V621_JDOODLE_DEPLOYMENT.md) for setup and the test report for validation gates.

## Java Brew 7.0.0
See [deployment](V7_DEPLOYMENT.md), [verification](V7_TEST_REPORT.md), [product strategy](V7_PRODUCT_STRATEGY.md). V19/V20 additive; verify CI and stage before production.
