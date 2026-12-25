USE skillnest;

INSERT INTO enrollments (user_id, course_id) VALUES (2, 1);
UPDATE enrollments SET progress = 120 WHERE id = 1;
DELETE FROM courses WHERE id = 1;