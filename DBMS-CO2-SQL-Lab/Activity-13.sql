-- -----------------------------------------------------
-- Course: MySQL Practical
-- Session: CO2 - Module 2
-- Activity: 13
-- Topic: Using ALL with a Subquery
-- Database: College Student Training and Placement
-- Author: Nandhana Pradeep
-- Date: 28-12-2026
-- -----------------------------------------------------

USE placement_management;

-- -----------------------------------------------------
-- Problem Description:
-- To compare CGPA, registration scores and training
-- programme fees against all values returned by
-- subqueries using the ALL operator.
-- -----------------------------------------------------

-- Task 1: Display students whose CGPA is greater than
-- ALL the CGPAs of BCA students.

SELECT *
FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);


-- Task 2: Display registrations whose score is greater
-- than ALL scores in Java Programming.

SELECT *
FROM Registrations
WHERE Score > ALL (
    SELECT r.Score
    FROM Registrations r
    JOIN TrainingPrograms t
    ON r.ProgramID = t.ProgramID
    WHERE t.ProgramName = 'Java Programming'
    AND r.Score IS NOT NULL
);


-- Task 3: Display training programmes whose fees are
-- greater than ALL fees of programmes by Trainer A.

SELECT *
FROM TrainingPrograms
WHERE Fee > ALL (
    SELECT Fee
    FROM TrainingPrograms
    WHERE Trainer = 'Trainer A'
);


-- Verification 1: Display CGPAs of BCA students.

SELECT StudentName, CGPA
FROM Students
WHERE Department = 'BCA';


-- Verification 2: Display scores for Java Programming.

SELECT t.ProgramName, r.Score
FROM Registrations r
JOIN TrainingPrograms t
ON r.ProgramID = t.ProgramID
WHERE t.ProgramName = 'Java Programming';


-- Verification 3: Display programmes by Trainer A.

SELECT ProgramName, Fee, Trainer
FROM TrainingPrograms
WHERE Trainer = 'Trainer A';