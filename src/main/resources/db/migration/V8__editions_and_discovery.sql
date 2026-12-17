-- Current edition and independently versioned future curriculum membership.
CREATE TABLE java_editions (
 version INTEGER PRIMARY KEY CHECK(version >= 8), title TEXT NOT NULL,
 status TEXT NOT NULL CHECK(status IN ('AVAILABLE','PLANNED')),
 summary TEXT NOT NULL
);
INSERT INTO java_editions VALUES
 (8,'Java 8','PLANNED','Historical foundations and functional Java.'),
 (11,'Java 11','PLANNED','Migration from Java 8 and library changes.'),
 (17,'Java 17','PLANNED','Records, sealed types and migration.'),
 (21,'Java 21','AVAILABLE','The complete 13-module Java backend engineering path.'),
 (25,'Java 25','PLANNED','Future curriculum edition; not yet published.');
CREATE TABLE edition_lessons (
 version INTEGER NOT NULL REFERENCES java_editions(version),
 lesson_id UUID NOT NULL REFERENCES lessons(id),
 PRIMARY KEY(version,lesson_id)
);
INSERT INTO edition_lessons SELECT 21,id FROM lessons;
CREATE TABLE discovery_feed (
 source TEXT NOT NULL, external_id TEXT NOT NULL, title TEXT NOT NULL,
 url TEXT NOT NULL, published_at TIMESTAMPTZ NOT NULL, fetched_at TIMESTAMPTZ NOT NULL DEFAULT now(),
 PRIMARY KEY(source,external_id)
);
CREATE INDEX discovery_feed_recent ON discovery_feed(published_at DESC);
CREATE TABLE content_refresh_state (
 id INTEGER PRIMARY KEY CHECK(id=1), last_attempt TIMESTAMPTZ,
 last_success TIMESTAMPTZ, status TEXT NOT NULL DEFAULT 'NEVER_RUN',
 last_detail TEXT NOT NULL DEFAULT '', lock_token UUID, locked_until TIMESTAMPTZ NOT NULL DEFAULT '-infinity',
 video_cursor INTEGER NOT NULL DEFAULT 0
);
INSERT INTO content_refresh_state(id) VALUES (1);
CREATE TABLE lesson_videos (
 lesson_id UUID NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
 video_id VARCHAR(11) NOT NULL CHECK(video_id ~ '^[A-Za-z0-9_-]{11}$'),
 title TEXT NOT NULL, channel TEXT NOT NULL, views BIGINT NOT NULL CHECK(views>=0),
 checked_at TIMESTAMPTZ NOT NULL DEFAULT now(),
 review_status TEXT NOT NULL DEFAULT 'PENDING' CHECK(review_status IN ('PENDING','APPROVED','REJECTED')),
 reviewed_at TIMESTAMPTZ, embeddable BOOLEAN NOT NULL DEFAULT true,
 PRIMARY KEY(lesson_id,video_id)
);
CREATE INDEX lesson_video_review ON lesson_videos(review_status,checked_at);
