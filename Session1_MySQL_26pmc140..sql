SELECT VERSION();
show databases; 
CREATE DATABASE college_db;
show databases;
USE college_db;
SELECT DATABASE();
show databases;
CREATE TABLE department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    building VARCHAR(50) DEFAULT 'Main Block'
);
show tables;
DESCRIBE department;
CREATE TABLE student
(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(60) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT CHECK (age >= 18),
    admission_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Active',
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);
show tables;
DESCRIBE student;
CREATE TABLE course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(60) NOT NULL,
    course_code VARCHAR(20) UNIQUE,
    duration INT CHECK (duration > 0),
    course_fee DECIMAL(10,2) CHECK (course_fee >= 0),
    status VARCHAR(20) DEFAULT 'Active'
);
show tables;
DESCRIBE course;
show tables;
INSERT INTO department
(department_name, building)
VALUES
('Computer Applications', 'Block A'),
('Commerce', 'Block B');
SELECT * FROM department;
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Anu', 'anu@gmail.com', 22, '2026-12-02', 1),
('Akhil', 'akhil@gmail.com', 24, '2026-12-02', 2);
SELECT * FROM student;
INSERT INTO course
(course_name, course_code, duration, course_fee)
VALUES
('Python Programming', 'PY101', 6, 5000),
('Database Management', 'DB101', 4, 4000);
SELECT * FROM course;
SELECT * FROM student;
SELECT * FROM department;
SELECT * FROM student
WHERE age > 22;
SELECT * FROM student
ORDER BY age ASC;
SELECT * FROM student
ORDER BY age DESC;
SELECT * FROM student
ORDER BY age DESC;
SELECT * FROM student
WHERE age BETWEEN 20 AND 23;
SELECT * FROM student
WHERE age BETWEEN 20 AND 23;
SELECT * FROM student
WHERE student_name = 'Anu';
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Anjali', 'anu@gmail.com', 23, '2026-12-02', 1);
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Rahul', 'rahul@gmail.com', 15, '2026-12-02', 1);
INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Anjali', 'anu@gmail.com', 23, '2026-12-02', 1);
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Rahul', 'rahul@gmail.com', 23, '2026-12-02', 99);
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Meera', 'meera@gmail.com', 22, '2026-12-02', 1);
SELECT * FROM student
WHERE email = 'meera@gmail.com';
SHOW TABLES;
DESCRIBE teacher;
SHOW DATABASES;
CREATE DATABASE library_db;
USE library_db;
SELECT DATABASE();
CREATE TABLE BOOK
(
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    price DECIMAL(8,2) CHECK (price > 0),
    publication_year INT CHECK (publication_year >= 1900)
);
SHOW TABLES;
CREATE TABLE MEMBER
(
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    membership_type VARCHAR(30) DEFAULT 'Regular',
    age INT CHECK (age >= 18)
);
SHOW TABLES;
DESCRIBE BOOK;
DESCRIBE MEMBER;
SHOW TABLES;
DESCRIBE BOOK;
USE library_db;
INSERT INTO BOOK
(title, isbn, price, publication_year)
VALUES
('Python Programming', 'ISBN101', 450, 2022),
('Database Systems', 'ISBN102', 550, 2023),
('Java Programming', 'ISBN103', 600, 2021);
SELECT * FROM BOOK;
SELECT title FROM BOOK;
SELECT * FROM BOOK
WHERE price > 500;
SELECT * FROM BOOK
ORDER BY price DESC;
SELECT COUNT(*) FROM BOOK;
UPDATE BOOK
SET price = 500
WHERE book_id = 1;
UPDATE MEMBER
SET membership_type = 'Premium'
WHERE member_id = 1;
SELECT * FROM BOOK;
DELETE FROM BOOK
WHERE book_id = 3;
SELECT * FROM BOOK;
DELETE FROM MEMBER
WHERE member_id = 2;
SELECT COUNT(*) FROM BOOK;
SELECT SUM(price) FROM BOOK;
SELECT AVG(price) FROM BOOK;
SELECT MAX(price) FROM BOOK;
SELECT MIN(price) FROM BOOK;
SELECT * FROM BOOK
WHERE price > 400;
SELECT * FROM BOOK
WHERE price BETWEEN 400 AND 600;
SELECT * FROM BOOK
WHERE price BETWEEN 400 AND 600;
SELECT * FROM BOOK
WHERE price > 400 AND publication_year > 2021;
SELECT * FROM BOOK
WHERE title LIKE 'P%';
SELECT * FROM BOOK
WHERE title LIKE '%g';
SELECT * FROM BOOK
WHERE title LIKE '%Java%';
SELECT * FROM BOOK
ORDER BY price ASC;
SELECT * FROM BOOK
ORDER BY price DESC;
SELECT * FROM BOOK
ORDER BY title ASC;
SELECT membership_type, COUNT(*)
FROM MEMBER
GROUP BY membership_type;
SELECT membership_type, AVG(age)
FROM MEMBER
GROUP BY membership_type;
SELECT DISTINCT membership_type
FROM MEMBER;
SELECT membership_type, COUNT(*) AS total_members
FROM MEMBER
GROUP BY membership_type
HAVING COUNT(*) > 1;
USE library_db;

CREATE TABLE ISSUE
(
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    member_id INT,
    issue_date DATE,
    return_date DATE,

    FOREIGN KEY (book_id) REFERENCES BOOK(book_id),
    FOREIGN KEY (member_id) REFERENCES MEMBER(member_id)
);
SHOW TABLES;
INSERT INTO ISSUE
(book_id, member_id, issue_date, return_date)
VALUES
(1, 1, '2026-12-01', '2026-12-15'),
(2, 1, '2026-12-02', '2026-12-16');
SELECT * FROM ISSUE;
SELECT
    BOOK.title,
    MEMBER.member_name,
    ISSUE.issue_date
FROM ISSUE
INNER JOIN BOOK
ON ISSUE.book_id = BOOK.book_id
INNER JOIN MEMBER
ON ISSUE.member_id = MEMBER.member_id;
USE library_db;

SELECT * FROM BOOK;
SELECT * FROM MEMBER;
INSERT INTO ISSUE
(book_id, member_id, issue_date, return_date)
VALUES
(1, 1, '2026-12-01', '2026-12-15'),
(2, 1, '2026-12-02', '2026-12-16');
SELECT * FROM ISSUE;
USE library_db;

INSERT INTO MEMBER
(member_name, email, membership_type, age)
VALUES
('Arun Kumar', 'arun@gmail.com', 'Regular', 21),
('Rahul Raj', 'rahul@gmail.com', 'Premium', 23);
SELECT * FROM MEMBER;
INSERT INTO ISSUE
(book_id, member_id, issue_date, return_date)
VALUES
(1, 1, '2026-12-01', '2026-12-15'),
(2, 1, '2026-12-02', '2026-12-16');
SELECT * FROM ISSUE;
SELECT
    BOOK.title,
    MEMBER.member_name,
    ISSUE.issue_date
FROM ISSUE
INNER JOIN BOOK
ON ISSUE.book_id = BOOK.book_id
INNER JOIN MEMBER
ON ISSUE.member_id = MEMBER.member_id;
SELECT
    BOOK.title,
    ISSUE.issue_date
FROM BOOK
LEFT JOIN ISSUE
ON BOOK.book_id = ISSUE.book_id;
SELECT
    MEMBER.member_name,
    ISSUE.issue_date
FROM ISSUE
RIGHT JOIN MEMBER
ON ISSUE.member_id = MEMBER.member_id;
SELECT
    BOOK.title,
    MEMBER.member_name
FROM BOOK
CROSS JOIN MEMBER;
SELECT *
FROM BOOK
WHERE price > (
    SELECT AVG(price)
    FROM BOOK
);
SELECT *
FROM BOOK
WHERE publication_year IN
(
    SELECT publication_year
    FROM BOOK
    GROUP BY publication_year
    HAVING COUNT(*) > 1
);
ALTER TABLE BOOK
ADD CONSTRAINT chk_price
CHECK (price > 0);
ALTER TABLE MEMBER
ADD CONSTRAINT ...
CHECK (...);
USE library_db;

ALTER TABLE MEMBER
ADD CONSTRAINT chk_age
CHECK (age >= 18);
START TRANSACTION;

UPDATE BOOK
SET price = 500
WHERE book_id = 1;

COMMIT;
START TRANSACTION;

UPDATE BOOK
SET price = 900
WHERE book_id = 1;

ROLLBACK;
SELECT * FROM BOOK;
CREATE VIEW book_details AS
SELECT title, price
FROM BOOK;
SELECT * FROM book_details;
DROP VIEW book_details;


