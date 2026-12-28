-- MySQL Practical
-- Session: CO2 - Module 2
-- Activity 17: Using OR Operator
-- Author: Nandhana Pradeep
-- Date: 28-12-2026

-- Description:
-- To retrieve students and registrations satisfying
-- at least one condition using the OR operator.

USE placement_management;

-- 1. Display students belonging to either MCA
-- or MBA department
SELECT *
FROM Students
WHERE Department = 'MCA'
OR Department = 'MBA';

-- 2. Display students from either Kottayam
-- or Idukki
SELECT *
FROM Students
WHERE City = 'Kottayam'
OR City = 'Idukki';

-- 3. Display students whose CGPA is greater
-- than 8.5 OR whose semester is 4
SELECT *
FROM Students
WHERE CGPA > 8.5
OR Semester = 4;

-- 4. Display registrations whose status is
-- Registered OR Completed
SELECT *
FROM Registrations
WHERE Status = 'Registered'
OR Status = 'Completed';

-- Verification:
-- Display available departments and cities
SELECT DISTINCT Department, City
FROM Students;

-- Display available registration statuses
SELECT DISTINCT Status
FROM Registrations;