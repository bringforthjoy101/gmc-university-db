-- ============================================================
-- Sample Data
-- ============================================================

-- ─── Students (3+) ───────────────────────────────────────────
INSERT INTO students (name, email, age) VALUES
    ('Alice Johnson',   'alice@university.edu',   21),
    ('Bob Smith',       'bob@university.edu',      23),
    ('Clara Diaz',      'clara@university.edu',    19),
    ('David Okafor',    'david@university.edu',    22);

-- ─── Instructors (3+) ────────────────────────────────────────
INSERT INTO instructors (name, department) VALUES
    ('Dr. Sarah Lee',       'Computer Science'),
    ('Prof. James Wright',  'Mathematics'),
    ('Dr. Amina Bello',     'Information Systems');

-- ─── Courses (3+) ────────────────────────────────────────────
-- instructor_id 1 = Dr. Sarah Lee
-- instructor_id 2 = Prof. James Wright
-- instructor_id 3 = Dr. Amina Bello
INSERT INTO courses (title, credits, instructor_id) VALUES
    ('Database Systems',        3, 3),
    ('Algorithms & Data Structures', 4, 1),
    ('Calculus II',             3, 2),
    ('Operating Systems',       3, 1);

-- ─── Enrollments (4+) ────────────────────────────────────────
-- Alice → Database Systems, Algorithms
-- Bob   → Database Systems, Calculus II
-- Clara → Operating Systems
INSERT INTO enrollments (student_id, course_id, grade) VALUES
    (1, 1, 'A'),   -- Alice  → Database Systems
    (1, 2, 'B+'),  -- Alice  → Algorithms
    (2, 1, 'B'),   -- Bob    → Database Systems
    (2, 3, 'A-'),  -- Bob    → Calculus II
    (3, 4, NULL);  -- Clara  → Operating Systems (no grade yet)
-- David (student_id=4) intentionally not enrolled (used in query 3)
