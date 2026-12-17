#!/bin/sh
# Test fixtures only. Never use on an actual learner database.
set -eu
psql --set=ON_ERROR_STOP=1 --set=uid="$1" --set=qid="$2" <<'SQL'
UPDATE review_queue SET due_at=now()-interval '1 second' WHERE user_id=:'uid'::uuid AND question_id=:'qid'::uuid AND stage<3;
SQL
