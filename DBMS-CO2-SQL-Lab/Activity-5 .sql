-- -----------------------------------------------------
-- Course: MySQL Practical
-- Session: CO2 - Module 2
-- Activity: 5
-- Topic: Transaction Management - COMMIT
-- Database: College Student Training and Placement
-- Author: Nandhana Pradeep
-- Date: 28-12-2026
-- -----------------------------------------------------

USE placement_management;

-- Problem Description:
-- The placement officer needs to increase the fee of a
-- selected training programme by Rs. 500 after management
-- approval. The updated fee must be permanently saved
-- using COMMIT.

-- Task 1: Display the existing training programme fee.

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;

-- Task 2: Start a transaction.

START TRANSACTION;

-- Task 3: Increase the programme fee by Rs. 500.

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 1;

-- Task 4: Verify the updated fee before committing.

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;

-- Task 5: Permanently save the changes.

COMMIT;

-- Task 6: Verify the committed changes.

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;