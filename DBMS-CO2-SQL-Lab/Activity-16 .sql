-- MySQL Practical
-- Session: CO2 - Module 2
-- Activity 16: Using AND Operator
-- Author: Nandhana Pradeep
-- Date: 28-12-2026

-- Description:
-- To shortlist students and registrations satisfying
-- multiple conditions simultaneously using AND.

USE placement_management;

-- 1. Display students whose CGPA is greater than 7.5
-- and whose department is MCA
SELECT *
FROM Students
WHERE CGPA > 7.5
AND Department = 'MCA';

-- 2. Display students whose CGPA is greater than 8.0
-- and who belong to Semester 2
SELECT *
FROM Students
WHERE CGPA > 8.0
AND Semester = 2;

-- 3. Display students from Kottayam
-- whose CGPA is greater than 7.0
SELECT *
FROM Students
WHERE City = 'Kottayam'
AND CGPA > 7.0;

-- 4. Display registrations whose status is Completed
-- and whose score is greater than 70
SELECT *
FROM Registrations
WHERE Status = 'Completed'
AND Score > 70;

-- Verification:
-- Display student details for checking eligibility
SELECT StudentID, StudentName, Department,
       Semester, CGPA, City
FROM Students;

-- Display registration details
SELECT RegistrationID, Status, Score
FROM Registrations;