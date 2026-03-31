# University Relational Database – Design & Query

A normalized relational database schema for a university information system, built with MySQL.

## Schema (3NF)

```
students        instructors
──────────      ───────────
student_id PK   instructor_id PK
name            name
email UNIQUE    department
age (>17)
                      ↓
courses ──────────────┘
───────
course_id PK
title UNIQUE
credits (>0)
instructor_id FK → instructors

enrollments (junction table)
───────────
enrollment_id PK
student_id FK → students
course_id  FK → courses
grade
UNIQUE(student_id, course_id)
```

## Normalization Notes
- **1NF**: All columns are atomic, no repeating groups
- **2NF**: No partial dependencies (all non-key columns depend on the full PK)
- **3NF**: No transitive dependencies (instructor info lives in its own table, not in courses)

## Files

| File | Purpose |
|------|---------|
| `schema.sql` | CREATE TABLE statements with all constraints |
| `seed.sql` | Sample data (4 students, 3 instructors, 3 courses, 4 enrollments) |
| `queries.sql` | All 5 required queries |

## How to Run

```bash
mysql -u root -p

CREATE DATABASE university_db;
USE university_db;

SOURCE schema.sql;
SOURCE seed.sql;
SOURCE queries.sql;
```

## Queries Covered
1. Students enrolled in "Database Systems"
2. All courses with instructor names
3. Students not enrolled in any course
4. Update a student's email
5. Delete a course by ID (cascades to enrollments)
