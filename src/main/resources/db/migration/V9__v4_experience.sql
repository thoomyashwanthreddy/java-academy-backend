-- Additive migration. Existing IDs, users, progress, questions, notes and XP remain intact.
UPDATE java_editions SET status='AVAILABLE', summary=CASE version
 WHEN 8 THEN 'Foundations, functional Java and legacy migration. Shared engineering topics include later-version comparisons.'
 WHEN 11 THEN 'Java 11 language/library changes, legacy modernization and shared backend engineering.'
 WHEN 17 THEN 'Records, sealed types and modern enterprise engineering.'
 WHEN 21 THEN 'Full Java 21 engineering path with historical and later-version comparisons.'
 WHEN 25 THEN 'Java 25 feature comparisons and shared backend engineering.' ELSE summary END;
INSERT INTO edition_lessons(version,lesson_id) SELECT e.version,l.id FROM java_editions e CROSS JOIN lessons l ON CONFLICT DO NOTHING;
CREATE TABLE lesson_evolution (
 lesson_id UUID NOT NULL REFERENCES lessons(id),version INT NOT NULL REFERENCES java_editions(version),
 explanation TEXT NOT NULL,feature_status TEXT NOT NULL,example TEXT,expected TEXT,
 PRIMARY KEY(lesson_id,version)
);
CREATE TABLE coding_problems (
 id VARCHAR(80) PRIMARY KEY,version INT NOT NULL REFERENCES java_editions(version),difficulty VARCHAR(20) NOT NULL CHECK(difficulty IN('Beginner','Intermediate','Advanced')),
 title TEXT NOT NULL,topic TEXT NOT NULL,task TEXT NOT NULL,context TEXT NOT NULL,example TEXT NOT NULL,
 signature TEXT NOT NULL,starter TEXT NOT NULL,hints TEXT[] NOT NULL,solution TEXT NOT NULL,explanation TEXT NOT NULL,complexity TEXT NOT NULL,
 harness TEXT NOT NULL,input_format TEXT NOT NULL
);
CREATE TABLE coding_tests (
 problem_id VARCHAR(80) NOT NULL REFERENCES coding_problems(id),test_index INT NOT NULL,stdin TEXT NOT NULL,expected TEXT NOT NULL,visible BOOLEAN NOT NULL,
 PRIMARY KEY(problem_id,test_index)
);
CREATE TABLE coding_attempts (
 id UUID PRIMARY KEY,user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,problem_id VARCHAR(80) NOT NULL REFERENCES coding_problems(id),
 source TEXT NOT NULL,passed INT NOT NULL,total INT NOT NULL,created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX coding_attempts_user ON coding_attempts(user_id,problem_id,created_at DESC);
CREATE TABLE community_feed_posts (
 id UUID PRIMARY KEY,user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
 title VARCHAR(160) NOT NULL,body TEXT NOT NULL,category VARCHAR(20) NOT NULL CHECK(category IN('IDEA','ACHIEVEMENT','QUESTION','BLOG')),
 status VARCHAR(20) NOT NULL DEFAULT 'PENDING' CHECK(status IN('PENDING','VISIBLE','REJECTED')),
 created_at TIMESTAMPTZ NOT NULL DEFAULT now(),reviewed_at TIMESTAMPTZ
);
CREATE INDEX community_feed_public ON community_feed_posts(status,created_at DESC);
CREATE TABLE community_feed_reports (
 user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,post_id UUID NOT NULL REFERENCES community_feed_posts(id) ON DELETE CASCADE,
 reason TEXT NOT NULL,created_at TIMESTAMPTZ NOT NULL DEFAULT now(),PRIMARY KEY(user_id,post_id)
);
CREATE TABLE developer_notebook (
 id UUID PRIMARY KEY,user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,title VARCHAR(150) NOT NULL,body TEXT NOT NULL,
 updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX developer_notebook_user ON developer_notebook(user_id,updated_at DESC);
