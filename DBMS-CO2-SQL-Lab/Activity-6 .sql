-- -----------------------------------------------------
-- Course: MySQL Practical
-- Session: CO2 - Module 2
-- Activity: 6
-- Topic: Transaction Management - ROLLBACK
-- Database: College Student Training and Placement
-- Author: Nandhana Pradeep
-- Date: 28-12-2026
-- -----------------------------------------------------

USE placement_management;

-- -----------------------------------------------------
-- Problem Description:
-- The placement officer accidentally modifies the fee
-- of a training programme. ROLLBACK is used to undo
-- the incorrect update and restore the original fee.
-- -----------------------------------------------------

-- Task 1: Display the current training programme fee.

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;


-- Task 2: Start a transaction.

START TRANSACTION;


-- Task 3: Update the fee to an incorrect amount.

UPDATE TrainingPrograms
SET Fee = 100
WHERE ProgramID = 1;


-- Task 4: Display the modified fee.

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;


-- Task 5: Undo the incorrect update.

ROLLBACK;


-- Task 6: Verify that the original fee is restored.

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;


-- Task 7: Start another transaction.

START TRANSACTION;


-- Task 8: Perform the correct fee update.

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 1;


-- Task 9: Verify the updated fee.

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;


-- Task 10: Permanently save the correct update.

COMMIT;


-- Task 11: Verify the committed fee.

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;