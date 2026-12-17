ALTER TABLE users ADD COLUMN daily_goal INTEGER NOT NULL DEFAULT 50 CHECK (daily_goal BETWEEN 10 AND 500);
ALTER TABLE users ADD COLUMN theme VARCHAR(10) NOT NULL DEFAULT 'dark' CHECK(theme IN ('dark','light','system'));
ALTER TABLE users ADD COLUMN learning_goal VARCHAR(30) NOT NULL DEFAULT 'BACKEND' CHECK(learning_goal IN ('BACKEND','INTERVIEW','FOUNDATIONS'));
ALTER TABLE users ADD COLUMN portfolio_public BOOLEAN NOT NULL DEFAULT false;
ALTER TABLE users ADD COLUMN portfolio_slug UUID NOT NULL DEFAULT gen_random_uuid() UNIQUE;
ALTER TABLE users ADD COLUMN timezone VARCHAR(64) NOT NULL DEFAULT 'UTC';
ALTER TABLE modules ADD COLUMN status VARCHAR(15) NOT NULL DEFAULT 'PREVIEW' CHECK(status IN ('PUBLISHED','PREVIEW'));
ALTER TABLE modules ADD COLUMN prerequisites TEXT NOT NULL DEFAULT '';
UPDATE modules SET status='PUBLISHED' WHERE slug IN ('core-java','spring-boot','rest-apis','hibernate-jpa');
UPDATE modules SET prerequisites=CASE slug
 WHEN 'core-java' THEN 'None' WHEN 'modern-java' THEN 'Core Java' WHEN 'concurrency' THEN 'Core Java, Modern Java'
 WHEN 'spring-boot' THEN 'Core Java' WHEN 'rest-apis' THEN 'Spring Boot, HTTP fundamentals' WHEN 'hibernate-jpa' THEN 'Core Java, SQL fundamentals'
 WHEN 'database-sql' THEN 'None' WHEN 'messaging' THEN 'REST APIs, SQL' WHEN 'build-ci-cd' THEN 'Core Java'
 WHEN 'containers' THEN 'Build tools, REST APIs' WHEN 'cloud-aws' THEN 'Containers, networking' WHEN 'design-system' THEN 'REST APIs, SQL, concurrency'
 ELSE 'Core Java, Spring Boot' END;
CREATE TABLE study_days (
 user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE, day DATE NOT NULL, PRIMARY KEY(user_id,day)
);
INSERT INTO study_days SELECT DISTINCT user_id, updated_at::date FROM lesson_progress ON CONFLICT DO NOTHING;
INSERT INTO study_days SELECT DISTINCT user_id, submitted_at::date FROM quiz_attempts ON CONFLICT DO NOTHING;
CREATE TABLE review_queue (
 user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE, question_id UUID NOT NULL REFERENCES questions(id),
 stage INTEGER NOT NULL DEFAULT 0 CHECK(stage BETWEEN 0 AND 3), due_at TIMESTAMPTZ NOT NULL DEFAULT now()+interval '1 day',
 mistakes INTEGER NOT NULL DEFAULT 1 CHECK(mistakes>0), PRIMARY KEY(user_id,question_id)
);
CREATE INDEX review_due ON review_queue(user_id,due_at);
CREATE TABLE daily_usage (
 user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE, kind VARCHAR(20) NOT NULL,
 day DATE NOT NULL DEFAULT CURRENT_DATE, used INTEGER NOT NULL CHECK(used>0), PRIMARY KEY(user_id,kind,day)
);
CREATE TABLE auth_throttle (
 bucket VARCHAR(80) PRIMARY KEY, window_start TIMESTAMPTZ NOT NULL, attempts INTEGER NOT NULL CHECK(attempts>0)
);
CREATE TABLE exercises (
 id UUID PRIMARY KEY, lesson_id UUID NOT NULL REFERENCES lessons(id), title TEXT NOT NULL, prompt TEXT NOT NULL, starter TEXT NOT NULL
);
CREATE TABLE exercise_tests (
 exercise_id UUID NOT NULL REFERENCES exercises(id) ON DELETE CASCADE, test_index INTEGER NOT NULL,
 stdin TEXT NOT NULL, expected TEXT NOT NULL, visible BOOLEAN NOT NULL DEFAULT false, PRIMARY KEY(exercise_id,test_index)
);
CREATE TABLE exercise_attempts (
 id UUID PRIMARY KEY, user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE, exercise_id UUID NOT NULL REFERENCES exercises(id),
 passed INTEGER NOT NULL, total INTEGER NOT NULL, created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX exercise_user_idx ON exercise_attempts(user_id,exercise_id);
CREATE TABLE interview_attempts (
 id UUID PRIMARY KEY,user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,lesson_id UUID NOT NULL REFERENCES lessons(id),
 rating INTEGER NOT NULL CHECK(rating BETWEEN 1 AND 5), elapsed_seconds INTEGER NOT NULL CHECK(elapsed_seconds BETWEEN 0 AND 3600),
 created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE community_posts (
 id UUID PRIMARY KEY, user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE, lesson_id UUID NOT NULL REFERENCES lessons(id),
 body TEXT NOT NULL CHECK(length(body) BETWEEN 1 AND 2000), created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
 status VARCHAR(12) NOT NULL DEFAULT 'PENDING' CHECK(status IN ('PENDING','VISIBLE','HIDDEN'))
);
CREATE INDEX community_lesson_idx ON community_posts(lesson_id,status,created_at);
CREATE TABLE community_reports (
 user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE, post_id UUID NOT NULL REFERENCES community_posts(id) ON DELETE CASCADE,
 reason VARCHAR(250) NOT NULL, created_at TIMESTAMPTZ NOT NULL DEFAULT now(), PRIMARY KEY(user_id,post_id)
);
CREATE TABLE learning_events (
 user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE, event VARCHAR(40) NOT NULL, lesson_id UUID REFERENCES lessons(id),
 created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX learning_events_user_idx ON learning_events(user_id,created_at);
CREATE TABLE tutor_cache (
 cache_key VARCHAR(64) PRIMARY KEY, content TEXT NOT NULL, expires_at TIMESTAMPTZ NOT NULL
);
