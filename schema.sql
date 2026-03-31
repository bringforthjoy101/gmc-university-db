-- ============================================================
-- University Relational Database
-- Normalized to 3NF
-- ============================================================

-- Drop tables in reverse dependency order (safe re-run)
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS students;

-- ─── Students ────────────────────────────────────────────────
CREATE TABLE students (
    student_id   INT AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(100)        NOT NULL,
    email        VARCHAR(150)        NOT NULL UNIQUE,
    age          INT                 NOT NULL,
    CONSTRAINT chk_age CHECK (age > 17)
);

-- ─── Instructors ─────────────────────────────────────────────
CREATE TABLE instructors (
    instructor_id   INT AUTO_INCREMENT PRIMARY KEY,
    name            VARCHAR(100)    NOT NULL,
    department      VARCHAR(100)    NOT NULL
);

-- ─── Courses ─────────────────────────────────────────────────
CREATE TABLE courses (
    course_id       INT AUTO_INCREMENT PRIMARY KEY,
    title           VARCHAR(150)    NOT NULL UNIQUE,
    credits         INT             NOT NULL,
    instructor_id   INT             NOT NULL,
    CONSTRAINT chk_credits CHECK (credits > 0),
    CONSTRAINT fk_course_instructor
        FOREIGN KEY (instructor_id)
        REFERENCES instructors(instructor_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- ─── Enrollments ─────────────────────────────────────────────
-- Junction table linking students and courses (many-to-many)
CREATE TABLE enrollments (
    enrollment_id   INT AUTO_INCREMENT PRIMARY KEY,
    student_id      INT             NOT NULL,
    course_id       INT             NOT NULL,
    grade           CHAR(2)         DEFAULT NULL,
    CONSTRAINT uq_enrollment UNIQUE (student_id, course_id),  -- no duplicate enrollments
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
