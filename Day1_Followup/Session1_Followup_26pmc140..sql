SHOW DATABASES;
USE college_db;
SHOW TABLES;
SELECT * FROM department;
INSERT INTO department (department_name, building)
VALUES
('Science', 'Block C'),
('Arts', 'Block D'); 
SELECT * FROM department;
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);
SELECT * FROM student;
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);
SELECT * FROM student;
DESCRIBE student;
SELECT * FROM department;
SHOW CREATE TABLE student;
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 5);
SELECT * FROM student;
DESCRIBE course;
SELECT * FROM course;
INSERT INTO course
(course_name, course_code, duration, course_fee, status)
VALUES
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');
SELECT * FROM course;
UPDATE student
SET department_id = 2
WHERE student_name = 'Arun Kumar';
SELECT * FROM student
WHERE student_name = 'Arun Kumar';
SELECT student_id, student_name, department_id
FROM student;
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Arun Kumar', 'arun.kumar@gmail.com', 21, '2026-12-04', 1);
SELECT * FROM student;
UPDATE student
SET department_id = 2
WHERE student_id = 18;
SELECT * FROM student
WHERE student_id = 18;
UPDATE course
SET course_fee = course_fee * 1.10
WHERE course_id > 0;
SELECT * FROM course;
DELETE FROM student
WHERE student_id = 17;
SELECT * FROM student;
DELETE FROM department
WHERE department_id = 5;
ALTER TABLE student
ADD phone_number VARCHAR(15);
DESCRIBE student;
ALTER TABLE student
MODIFY student_name VARCHAR(100);
DESCRIBE student;
ALTER TABLE department
DROP COLUMN building;
DESCRIBE department;
SELECT *
FROM student
WHERE age > 20
AND department_id = 1;
SELECT *
FROM student
WHERE email LIKE '%@gmail.com';
SELECT *
FROM student
ORDER BY admission_date DESC;
SELECT
    COUNT(*) AS total_students,
    AVG(age) AS average_age
FROM student;
SELECT
    department_id,
    COUNT(*) AS total_students
FROM student
GROUP BY department_id;
SELECT
    student.student_name,
    student.email,
    department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;

