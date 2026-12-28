-- -----------------------------------------------------
-- Course: MySQL Practical
-- Session: CO2 - Module 2
-- Activity: 12
-- Topic: Using IN
-- Database: College Student Training and Placement
-- Author: Nandhana Pradeep
-- Date: 28-12-2026
-- -----------------------------------------------------

USE placement_management;

-- -----------------------------------------------------
-- Problem Description:
-- To retrieve students based on departments, cities
-- and semesters, registrations based on status, and
-- programmes based on trainers.
-- -----------------------------------------------------

-- Task 1: Display students belonging to
-- MCA, MBA or BCA departments.

SELECT *
FROM Students
WHERE Department IN ('MCA', 'MBA', 'BCA');


-- Task 2: Display students from
-- Kottayam, Idukki or Ernakulam.

SELECT *
FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');


-- Task 3: Display registrations with
-- Registered or Completed status.

SELECT *
FROM Registrations
WHERE Status IN ('Registered', 'Completed');


-- Task 4: Display training programmes
-- conducted by either of two trainers.

SELECT *
FROM TrainingPrograms
WHERE Trainer IN ('Trainer A', 'Trainer B');


-- Task 5: Display students belonging to
-- Semester 2, 3 or 4.

SELECT *
FROM Students
WHERE Semester IN (2, 3, 4);


-- Verification: Display distinct departments.

SELECT DISTINCT Department
FROM Students;


-- Display distinct cities.

SELECT DISTINCT City
FROM Students;


-- Display available trainers.

SELECT DISTINCT Trainer
FROM TrainingPrograms;