CREATE TABLE users (
 id UUID PRIMARY KEY, email VARCHAR(254) NOT NULL UNIQUE, display_name VARCHAR(100) NOT NULL,
 password_hash VARCHAR(100) NOT NULL, level VARCHAR(20) NOT NULL CHECK(level IN ('BEGINNER','EXPERIENCED')),
 created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE sessions (
 token_hash VARCHAR(64) PRIMARY KEY, user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
 expires_at TIMESTAMPTZ NOT NULL
);
CREATE TABLE modules (
 id UUID PRIMARY KEY, slug VARCHAR(100) NOT NULL UNIQUE, title VARCHAR(180) NOT NULL,
 description TEXT NOT NULL, sort_order INT NOT NULL UNIQUE, level VARCHAR(30) NOT NULL, accent VARCHAR(16) NOT NULL
);
CREATE TABLE lessons (
 id UUID PRIMARY KEY, module_id UUID NOT NULL REFERENCES modules(id), slug VARCHAR(120) NOT NULL UNIQUE,
 title VARCHAR(180) NOT NULL, summary TEXT NOT NULL, sort_order INT NOT NULL, difficulty VARCHAR(20) NOT NULL,
 estimated_minutes INT NOT NULL CHECK(estimated_minutes>0), lesson_group VARCHAR(100) NOT NULL,
 content_markdown TEXT NOT NULL, advanced TEXT NOT NULL, code_example TEXT NOT NULL, expected_output TEXT NOT NULL,
 practice TEXT NOT NULL, interview_question TEXT NOT NULL, interview_answer TEXT NOT NULL, visualizer VARCHAR(40),
 UNIQUE(module_id,sort_order)
);
CREATE TABLE lesson_progress (
 user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE, lesson_id UUID NOT NULL REFERENCES lessons(id),
 completion_percent INT NOT NULL DEFAULT 0 CHECK(completion_percent BETWEEN 0 AND 100),
 updated_at TIMESTAMPTZ NOT NULL DEFAULT now(), PRIMARY KEY(user_id,lesson_id)
);
CREATE TABLE questions (
 id UUID PRIMARY KEY, lesson_id UUID NOT NULL REFERENCES lessons(id), sort_order INT NOT NULL,
 prompt TEXT NOT NULL, option_a TEXT NOT NULL, option_b TEXT NOT NULL, option_c TEXT NOT NULL, option_d TEXT NOT NULL,
 correct_option INT NOT NULL CHECK(correct_option BETWEEN 0 AND 3), explanation TEXT NOT NULL, UNIQUE(lesson_id,sort_order)
);
CREATE TABLE quiz_attempts (
 id UUID PRIMARY KEY, user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE, lesson_id UUID NOT NULL REFERENCES lessons(id),
 score INT NOT NULL CHECK(score BETWEEN 0 AND 100), submitted_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_quiz_attempts_user_lesson ON quiz_attempts(user_id,lesson_id,submitted_at DESC);
CREATE TABLE lesson_notes (
 user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE, lesson_id UUID NOT NULL REFERENCES lessons(id),
 note TEXT NOT NULL DEFAULT '', bookmarked BOOLEAN NOT NULL DEFAULT false, PRIMARY KEY(user_id,lesson_id)
);
CREATE TABLE xp_ledger (
 user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE, event_key VARCHAR(150) NOT NULL,
 points INT NOT NULL CHECK(points>0), created_at TIMESTAMPTZ NOT NULL DEFAULT now(), PRIMARY KEY(user_id,event_key)
);
CREATE TABLE labs (
 id VARCHAR(80) PRIMARY KEY, title VARCHAR(160) NOT NULL, category VARCHAR(20) NOT NULL,
 difficulty VARCHAR(20) NOT NULL, summary TEXT NOT NULL, requirements TEXT NOT NULL, checklist TEXT NOT NULL
);
CREATE TABLE lab_checks (
 user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE, lab_id VARCHAR(80) NOT NULL REFERENCES labs(id),
 task_index INT NOT NULL CHECK(task_index>=0), PRIMARY KEY(user_id,lab_id,task_index)
);
CREATE TABLE tutor_messages (
 id UUID PRIMARY KEY, user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
 lesson_id UUID REFERENCES lessons(id), role VARCHAR(12) NOT NULL CHECK(role IN ('user','assistant')),
 content TEXT NOT NULL, created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_tutor_user ON tutor_messages(user_id,created_at);
