-- Operator-only, connect to the academy PostgreSQL database as a scoped curator/admin.
-- Do not grant these write privileges to learner accounts.
-- Do not approve an entire batch blindly. Check relevance, accuracy, Java version,
-- content ownership/embedding, language, age suitability and quality before approval.

SELECT status, last_attempt, last_success, last_detail, video_cursor
FROM content_refresh_state WHERE id=1;

SELECT l.slug, l.title AS lesson, v.video_id, v.title, v.channel, v.views,
       v.checked_at, v.review_status,
       'https://www.youtube.com/watch?v=' || v.video_id AS review_url
FROM lesson_videos v JOIN lessons l ON l.id=v.lesson_id
WHERE v.review_status='PENDING' AND v.embeddable
  AND v.checked_at > now()-interval '29 days'
ORDER BY l.slug,v.views DESC;

-- After manually verifying a specific video and lesson:
-- UPDATE lesson_videos SET review_status='APPROVED',reviewed_at=now()
-- WHERE lesson_id=(SELECT id FROM lessons WHERE slug='REPLACE_WITH_LESSON_SLUG')
--   AND video_id='REPLACE_WITH_ACTUAL_VIDEO_ID' AND checked_at>now()-interval '29 days'
--   AND embeddable AND review_status='PENDING';

-- Reject or unpublish a particular recommendation:
-- UPDATE lesson_videos SET review_status='REJECTED',reviewed_at=now()
-- WHERE lesson_id=(SELECT id FROM lessons WHERE slug='REPLACE_WITH_LESSON_SLUG')
--   AND video_id='REPLACE_WITH_ACTUAL_VIDEO_ID';

SELECT l.slug, v.title, v.channel, v.views, v.checked_at, v.reviewed_at
FROM lesson_videos v JOIN lessons l ON l.id=v.lesson_id
WHERE v.review_status='APPROVED'
ORDER BY l.slug,v.views DESC;

SELECT source,title,url,published_at,fetched_at FROM discovery_feed
ORDER BY published_at DESC LIMIT 30;
