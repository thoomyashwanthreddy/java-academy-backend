-- Existing editorial, learner, curriculum and Flyway rows remain intact.
ALTER TABLE discovery_feed ADD COLUMN release_notes TEXT NOT NULL DEFAULT '' CHECK (char_length(release_notes)<=12000);
CREATE INDEX IF NOT EXISTS quiz_attempts_user_lesson_recent ON quiz_attempts(user_id,lesson_id,submitted_at DESC,id DESC);
