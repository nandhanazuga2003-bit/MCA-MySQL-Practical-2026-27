-- -----------------------------------------------------
-- Course: MySQL Practical
-- Session: CO2 - Module 2
-- Activity: 10
-- Topic: Conditional Restrictions - Comparison Operators
-- Database: College Student Training and Placement
-- Author: Nandhana Pradeep
-- Date: 28-12-2026
-- -----------------------------------------------------

USE placement_management;

-- -----------------------------------------------------
-- Problem Description:
-- The college wants to identify students based on their
-- academic performance and retrieve training programmes
-- and registrations using comparison operators.
-- -----------------------------------------------------

-- Task 1: Display students whose CGPA is greater than 8.0.

SELECT *
FROM Students
WHERE CGPA > 8.0;


-- Task 2: Display students whose CGPA is less than 6.0.

SELECT *
FROM Students
WHERE CGPA < 6.0;


-- Task 3: Display students whose CGPA is equal to 8.5.

SELECT *
FROM Students
WHERE CGPA = 8.5;


-- Task 4: Display students whose CGPA is not equal to 7.0.

SELECT *
FROM Students
WHERE CGPA <> 7.0;


-- Task 5: Display students whose CGPA is greater than
-- or equal to 7.0.

SELECT *
FROM Students
WHERE CGPA >= 7.0;


-- Task 6: Display students whose CGPA is less than
-- or equal to 6.5.

SELECT *
FROM Students
WHERE CGPA <= 6.5;


-- Task 7: Display training programmes whose fees
-- are greater than Rs. 5000.

SELECT *
FROM TrainingPrograms
WHERE Fee > 5000;


-- Task 8: Display registrations where the score
-- is less than 50.

SELECT *
FROM Registrations
WHERE Score < 50;