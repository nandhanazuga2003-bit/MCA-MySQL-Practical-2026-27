-- -----------------------------------------------------
-- Course: MySQL Practical
-- Session: CO2 - Module 2
-- Activity: 14
-- Topic: Using LIKE
-- Database: College Student Training and Placement
-- Author: Nandhana Pradeep
-- Date: 28-12-2026
-- -----------------------------------------------------

USE placement_management;

-- -----------------------------------------------------
-- Problem Description:
-- To search for students and training programmes
-- using pattern matching with the LIKE operator.
-- -----------------------------------------------------

-- Task 1: Display students whose names begin
-- with the letter 'A'.

SELECT *
FROM Students
WHERE StudentName LIKE 'A%';


-- Task 2: Display students whose names end
-- with the letter 'a'.

SELECT *
FROM Students
WHERE StudentName LIKE '%a';


-- Task 3: Display students whose names contain
-- the sequence 'an'.

SELECT *
FROM Students
WHERE StudentName LIKE '%an%';


-- Task 4: Display students whose names have
-- 'a' as the second character.

SELECT *
FROM Students
WHERE StudentName LIKE '_a%';


-- Task 5: Display training programmes whose
-- names contain the word 'Java'.

SELECT *
FROM TrainingPrograms
WHERE ProgramName LIKE '%Java%';


-- Task 6: Display students whose names
-- contain exactly five characters.

SELECT *
FROM Students
WHERE StudentName LIKE '_____';


-- Verification 1: Display all student names.

SELECT StudentID, StudentName
FROM Students;


-- Verification 2: Display all training programme names.

SELECT ProgramID, ProgramName
FROM TrainingPrograms;