-- Removes everything seed.sql added. Leaves real users, courses and the original N5 vocabulary alone.
BEGIN;
DELETE FROM vocabulary_set_words WHERE set_id LIKE 'demo-set-%';
DELETE FROM vocabulary_sets WHERE id LIKE 'demo-set-%';
DELETE FROM xp_events WHERE ref_key LIKE 'demo:%';
DELETE FROM user_learning_progress WHERE vocab_id IN (
  SELECT e.id FROM vocab_entries e JOIN vocab_courses c ON c.id = e.course_id
  WHERE c.title LIKE 'N5 – %' OR c.title LIKE 'N4 – %' OR c.title LIKE 'N3 – %');
DELETE FROM user_learning_progress WHERE user_id IN (SELECT id FROM users WHERE email LIKE '%@demo.miraigo.local');
DELETE FROM xp_events WHERE user_id IN (SELECT id FROM users WHERE email LIKE '%@demo.miraigo.local');
DELETE FROM users WHERE email LIKE '%@demo.miraigo.local';
DELETE FROM vocab_entries WHERE course_id IN (SELECT id FROM vocab_courses WHERE title LIKE 'N5 – %' OR title LIKE 'N4 – %' OR title LIKE 'N3 – %');
DELETE FROM vocab_courses WHERE title LIKE 'N5 – %' OR title LIKE 'N4 – %' OR title LIKE 'N3 – %';
COMMIT;
