# University Relational Database – Design & Query

A normalized relational database schema for a university information system, covering Students, Instructors, Courses, and Enrollments.

## Schema (3NF)

```
students        instructors
---------       -----------
student_id PK   instructor_id PK
name            name
email UNIQUE    department
age (> 17)

courses                         enrollments
-------                         -----------
course_id PK                    enrollment_id PK
title UNIQUE                    student_id FK → students
credits (> 0)                   course_id  FK → courses
instructor_id FK → instructors  grade
```

### Normalization Notes
- **1NF** – All columns are atomic, no repeating groups
- **2NF** – No partial dependencies (all non-key columns depend on the full PK)
- **3NF** – No transitive dependencies (e.g., instructor details live in their own table, not in courses)

## Files

| File | Description |
|------|-------------|
| `schema.sql` | CREATE TABLE statements with all constraints |
| `seed.sql` | INSERT sample data (4 students, 3 instructors, 4 courses, 5 enrollments) |
| `queries.sql` | All 5 required queries |

## How to Run

```bash
# Import into MySQL
mysql -u root -p < schema.sql
mysql -u root -p < seed.sql
mysql -u root -p < queries.sql
```

Or run them in sequence inside the MySQL shell:
```sql
SOURCE schema.sql;
SOURCE seed.sql;
SOURCE queries.sql;
```

## Queries Summary

1. Students enrolled in "Database Systems" → JOIN across 3 tables
2. All courses with instructor names → JOIN courses + instructors
3. Students not enrolled in any course → LEFT JOIN + WHERE IS NULL
4. Update student email → UPDATE with WHERE clause
5. Delete a course by ID → DELETE (CASCADE removes related enrollments)
