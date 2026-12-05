use college_db;
INSERT INTO department 
(department_name, building) 
VALUES 
('Computer Applications', 'Block A'), 
('Commerce', 'Block B'); 
 
SELECT * FROM department; 

INSERT INTO student 
(student_name, email, age, admission_date, department_id) 
VALUES 
('John Doe', 'john@gmail.com', 25, '2023-09-10', 1); 
 
SELECT * FROM student; 