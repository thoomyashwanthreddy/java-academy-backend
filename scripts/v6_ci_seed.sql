-- DISPOSABLE CI DATABASE ONLY. Never execute against production or Neon.
CREATE EXTENSION IF NOT EXISTS pgcrypto;
INSERT INTO users(id,email,display_name,password_hash,level,email_verified)
VALUES ('10000000-0000-0000-0000-000000000001','v6-ci-one@example.test','CI Learner One',crypt('LocalTestPass123!',gen_salt('bf',12)),'BEGINNER',TRUE),
('10000000-0000-0000-0000-000000000002','v6-ci-two@example.test','CI Learner Two',crypt('LocalTestPass123!',gen_salt('bf',12)),'BEGINNER',TRUE),
('10000000-0000-0000-0000-000000000003','v6-ci-unverified@example.test','CI Unverified',crypt('LocalTestPass123!',gen_salt('bf',12)),'BEGINNER',FALSE)
ON CONFLICT(email) DO NOTHING;
