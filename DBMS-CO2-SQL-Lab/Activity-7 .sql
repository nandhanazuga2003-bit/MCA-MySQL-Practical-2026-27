-- -----------------------------------------------------
-- Course: MySQL Practical
-- Session: CO2 - Module 2
-- Activity: 7
-- Topic: Simple SELECT Statements
-- Database: College Student Training and Placement
-- Author: Nandhana Pradeep
-- Date: 28-12-2026
-- -----------------------------------------------------

USE placement_management;

-- -----------------------------------------------------
-- Problem Description:
-- The placement officer wants to view all records and
-- retrieve specific columns from the Students,
-- TrainingPrograms and Registrations tables.
-- -----------------------------------------------------

-- Task 1: Display all records from the Students table.

SELECT *
FROM Students;

-- Task 2: Display all records from TrainingPrograms.

SELECT *
FROM TrainingPrograms;

-- Task 3: Display all records from Registrations.

SELECT *
FROM Registrations;

-- Task 4: Display StudentName, Department and CGPA.

SELECT StudentName, Department, CGPA
FROM Students;

-- Task 5: Display ProgramName and Fee.

SELECT ProgramName, Fee
FROM TrainingPrograms;

-- Task 6: Display StudentID, ProgramID and Status.

SELECT StudentID, ProgramID, Status
FROM Registrations;

-- Task 7: Display student names and CGPAs
-- using column aliases.

SELECT
    StudentName AS `Student Name`,
    CGPA AS `Student CGPA`
FROM Students;