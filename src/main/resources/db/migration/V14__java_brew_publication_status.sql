-- Preserve all lessons, memberships, progress and attempts.
-- Java 27 is an outlook until its course is editorially reviewed and released.
UPDATE java_editions
SET status='PLANNED',summary='Upcoming edition outlook. Version-specific lessons will be published after release and editorial verification.'
WHERE version=27;
