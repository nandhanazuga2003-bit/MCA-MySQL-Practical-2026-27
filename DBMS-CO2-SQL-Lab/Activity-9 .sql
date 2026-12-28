-- -----------------------------------------------------
-- Course: MySQL Practical
-- Session: CO2 - Module 2
-- Activity: 9
-- Topic: Using DISTINCT
-- Database: College Student Training and Placement
-- Author: Nandhana Pradeep
-- Date: 28-12-2026
-- -----------------------------------------------------

USE placement_management;

-- -----------------------------------------------------
-- Problem Description:
-- The placement officer wants to identify the unique
-- departments, cities, registration statuses, semesters
-- and training programmes represented in the database.
-- -----------------------------------------------------

-- Task 1: Display different departments.

SELECT DISTINCT Department
FROM Students;


-- Task 2: Display different cities.

SELECT DISTINCT City
FROM Students;


-- Task 3: Display different registration statuses.

SELECT DISTINCT Status
FROM Registrations;


-- Task 4: Display different semesters.

SELECT DISTINCT Semester
FROM Students;


-- Task 5: Display unique combinations of
-- Department and City.

SELECT DISTINCT Department, City
FROM Students;


-- Task 6: Display different training programmes
-- for which students have registered.

SELECT DISTINCT TP.ProgramName
FROM TrainingPrograms TP
JOIN Registrations R
ON TP.ProgramID = R.ProgramID;