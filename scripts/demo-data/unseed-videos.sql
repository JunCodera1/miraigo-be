-- Reverts seed-videos.sql: the four N5 lessons go back to having no video, and the two added courses are removed.
BEGIN;
UPDATE course_lessons SET video_url = NULL WHERE id IN (1, 2, 3, 4) AND video_url LIKE '%/audio/lessons/%';
DELETE FROM course_lessons WHERE section_id IN (SELECT s.id FROM course_sections s JOIN course_chapters ch ON ch.id = s.chapter_id JOIN courses c ON c.id = ch.course_id WHERE c.name IN ('JLPT N4 Foundations', 'JLPT N3 Foundations'));
DELETE FROM course_sections WHERE chapter_id IN (SELECT ch.id FROM course_chapters ch JOIN courses c ON c.id = ch.course_id WHERE c.name IN ('JLPT N4 Foundations', 'JLPT N3 Foundations'));
DELETE FROM course_chapters WHERE course_id IN (SELECT id FROM courses WHERE name IN ('JLPT N4 Foundations', 'JLPT N3 Foundations'));
DELETE FROM courses WHERE name IN ('JLPT N4 Foundations', 'JLPT N3 Foundations');
COMMIT;
