-- ==================================================
-- COLLEGE TRAINING AND PLACEMENT MANAGEMENT SYSTEM
-- DATABASE DESIGN AND IMPLEMENTATION
-- Student: JOEL BABY JACOB
-- Register Number: 26PMC134
-- Programme: MCA
-- ==================================================


-- ==================================================
-- PROJECT: COLLEGE TRAINING AND PLACEMENT MANAGEMENT
-- DATABASE: college_db
-- MODULE: CO2 - TCL COMMANDS
-- ACTIVITY: 06 - TRANSACTION MANAGEMENT (ROLLBACK)
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To demonstrate how ROLLBACK undoes uncommitted
-- changes and how COMMIT permanently saves them.
-- ==================================================


-- ==================================================
-- 1. DISPLAY CURRENT FEE OF TRAINING PROGRAMME
-- ==================================================

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 102;


-- ==================================================
-- 2. UPDATE FEE TO AN INCORRECT AMOUNT (ROLLBACK)
-- ==================================================

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = 99999.00
WHERE ProgramID = 102;

-- Verify the temporary uncommitted fee
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 102;

-- Undo the incorrect update
ROLLBACK;

-- Verify that the original fee has been restored
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 102;


-- ==================================================
-- 3. PERFORM A VALID UPDATE AND COMMIT
-- ==================================================

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = 8500.00
WHERE ProgramID = 102;

-- Verify the updated fee before committing
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 102;

-- Permanently save the valid update
COMMIT;


-- ==================================================
-- 4. FINAL VERIFICATION
-- ==================================================

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 102;


-- ==================================================
-- END OF ACTIVITY 06
-- ==================================================