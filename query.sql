--- CONSULTA 1
SELECT * from enrollments where course_id= 1;
--- CONSULTA 2
select * from enrollments where completion_percentage < 10;
--- CONSULTA 3
select * from enrollments where instructor is NULL;
--- CONSULTA 4
SELECT * from enrollments where passed = false ORDER BY completion_percentage DESC LIMIT 5;
--- CONSULTA 5
SELECT * from enrollments WHERE enrollment_date >= '2024-05-07' ORDER BY enrollment_date DESC;
--- CONSULTA 6
INSERT INTO enrollments (
    id,
    student_id,
    student_name,
    student_email,
    course_id,
    course_title,
    category,
    enrollment_date,
    completion_percentage,
    passed,
    monthly_fee_paid,
    instructor
)
VALUES (
    18,
    3,
    'Lucia Fernandes',
    'lucia.fernandes@student.edutrack.com',
    5,
    'Advanced Python',
    'Programming',
    '2025-04-01',
    0,
    false,
    69.99,
    'Carlos Vega'
);
--- Consulta 7
UPDATE enrollments SET instructor = 'Pending assignment' WHERE instructor IS NULL;
--- Consulta 8
SELECT * FROM enrollments WHERE student_email LIKE '%@test.com';
DELETE FROM enrollments WHERE student_email LIKE '%@test.com';
--- Consulta 9
SELECT category, COUNT(*) FROM enrollments GROUP BY category;
--- Consulta 10
SELECT course_title, AVG(completion_percentage) FROM enrollments GROUP BY course_title ORDER BY AVG(completion_percentage) ASC;
--- Consulta 11
SELECT course_title, COUNT(*) FROM enrollments GROUP BY course_title HAVING COUNT(*) > 3;
---Consulta 12
SELECT category, SUM(monthly_fee_paid) FROM enrollments GROUP BY category ORDER BY SUM(monthly_fee_paid) DESC;