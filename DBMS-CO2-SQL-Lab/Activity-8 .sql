-- -----------------------------------------------------
-- Course: MySQL Practical
-- Session: CO2 - Module 2
-- Activity: 8
-- Topic: Arithmetic Operators in SQL Statements
-- Database: College Student Training and Placement
-- Author: Nandhana Pradeep
-- Date: 28-12-2026
-- -----------------------------------------------------

USE placement_management;

-- -----------------------------------------------------
-- Problem Description:
-- The college wants to calculate revised training fees,
-- student performance statistics and registration scores
-- using arithmetic operators in SQL.
-- -----------------------------------------------------

-- Task 1: Display programme fee with an additional
-- Rs. 500 administrative charge.

SELECT
    ProgramName,
    Fee,
    Fee + 500 AS Fee_With_Administrative_Charge
FROM TrainingPrograms;

-- Task 2: Display programme fee after a 10% increase.

SELECT
    ProgramName,
    Fee,
    Fee * 1.10 AS Fee_After_10_Percent_Increase
FROM TrainingPrograms;

-- Task 3: Display programme fee after a 15% discount.

SELECT
    ProgramName,
    Fee,
    Fee * 0.85 AS Fee_After_Discount
FROM TrainingPrograms;

-- Task 4: Display CGPA multiplied by 10.

SELECT
    StudentName,
    CGPA,
    CGPA * 10 AS Percentage_Equivalent
FROM Students;

-- Task 5: Display CGPA and its difference from 8.0.

SELECT
    StudentName,
    CGPA,
    CGPA - 8.0 AS Difference_From_8
FROM Students;

-- Task 6: Display registration score increased
-- by 5 bonus marks.

SELECT
    RegistrationID,
    Score,
    Score + 5 AS Score_With_Bonus
FROM Registrations;

-- Task 7: Display remaining fee after deducting
-- Rs. 1000 advance payment.

SELECT
    ProgramName,
    Fee,
    Fee - 1000 AS Remaining_Fee
FROM TrainingPrograms;