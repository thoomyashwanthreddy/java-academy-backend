#!/bin/bash
# Disposable CI database only. No production URLs or secrets accepted.
set -euo pipefail
test "${MOCK_PROVIDERS:-}" = 1
test "${PGHOST:-}" = localhost
test "${PGDATABASE:-}" = academy
psql -v ON_ERROR_STOP=1 -c 'CREATE DATABASE academy_upgrade'
export PGDATABASE=academy_upgrade
export DATABASE_URL=jdbc:postgresql://localhost:5432/academy_upgrade
export SERVER_PORT=8081
export CONTENT_BOT_ENABLED=false
pid=
cleanup(){ if [ -n "$pid" ];then kill "$pid" 2>/dev/null || true; wait "$pid" 2>/dev/null || true;fi; }
trap cleanup EXIT
start(){
  java -jar target/java-academy-backend-7.1.0.jar "$@" >> /tmp/upgrade.log 2>&1 &
  pid=$!
  for i in $(seq 1 90);do
    if curl -fsS http://localhost:8081/actuator/health >/dev/null;then return 0;fi
    if ! kill -0 "$pid" 2>/dev/null;then cat /tmp/upgrade.log;return 1;fi
    sleep 2
  done
  cat /tmp/upgrade.log;return 1
}
start --spring.flyway.target=20
test "$(psql -Atc 'SELECT max(version::int) FROM flyway_schema_history WHERE success')" = 20
psql -v ON_ERROR_STOP=1 -f scripts/v6_ci_seed.sql
psql -v ON_ERROR_STOP=1 -c "INSERT INTO lesson_progress(user_id,lesson_id,completion_percent) SELECT '10000000-0000-0000-0000-000000000001',id,100 FROM lessons WHERE slug='java-basics';"
psql -v ON_ERROR_STOP=1 -c "INSERT INTO lesson_notes(user_id,lesson_id,note,bookmarked) SELECT '10000000-0000-0000-0000-000000000001',id,'Upgrade fixture',true FROM lessons WHERE slug='java-basics';"
cleanup;pid=
# Preserve V1–V20 history and user data while applying V21 through V24.
start
test "$(psql -Atc 'SELECT max(version::int) FROM flyway_schema_history WHERE success')" = 24
test "$(psql -Atc "SELECT count(*) FROM lesson_progress WHERE completion_percent=100 AND user_id='10000000-0000-0000-0000-000000000001'")" = 1
test "$(psql -Atc "SELECT count(*) FROM lesson_notes WHERE note='Upgrade fixture' AND bookmarked")" = 1
test "$(psql -Atc "SELECT count(*) FROM coding_problems WHERE id LIKE 'v7x-%'")" = 18
test "$(psql -Atc "SELECT count(*) FROM coding_tests WHERE problem_id LIKE 'v7x-%'")" = 72
test "$(psql -Atc "SELECT count(*) FROM coding_problems WHERE id LIKE 'v71-%'")" = 6
test "$(psql -Atc "SELECT count(*) FROM coding_tests WHERE problem_id LIKE 'v71-%'")" = 24
test "$(psql -Atc "SELECT count(*) FROM lessons WHERE position('## Runnable engineering example' in content_markdown)>0")" -ge 14
echo 'PASS V20 to V24 upgrade retains learner and progress fixtures'
