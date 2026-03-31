-- ============================================================
-- Step 4 – Query Execution
-- ============================================================

-- ─── Query 1 ─────────────────────────────────────────────────
-- Retrieve all students enrolled in the course "Database Systems"
SELECT
    s.student_id,
    s.name        AS student_name,
    s.email,
    e.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses    c ON e.course_id   = c.course_id
WHERE c.title = 'Database Systems';


-- ─── Query 2 ─────────────────────────────────────────────────
-- List all courses along with the names of their instructors
SELECT
    c.course_id,
    c.title       AS course_title,
    c.credits,
    i.name        AS instructor_name,
    i.department
FROM courses c
JOIN instructors i ON c.instructor_id = i.instructor_id
ORDER BY c.course_id;


-- ─── Query 3 ─────────────────────────────────────────────────
-- Find students who are NOT enrolled in any course
SELECT
    s.student_id,
    s.name,
    s.email
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.student_id IS NULL;


-- ─── Query 4 ─────────────────────────────────────────────────
-- Update the email address of a student (Bob Smith, student_id = 2)
UPDATE students
SET email = 'bob.smith@university.edu'
WHERE student_id = 2;

-- Verify the update
SELECT student_id, name, email FROM students WHERE student_id = 2;


-- ─── Query 5 ─────────────────────────────────────────────────
-- Delete a course by its ID (Calculus II, course_id = 3)
-- Note: ON DELETE CASCADE will also remove related enrollment records
DELETE FROM courses
WHERE course_id = 3;

-- Verify deletion
SELECT * FROM courses;
