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
-- ACTIVITY: 05 - COMMIT COMMAND
-- ==================================================


USE college_db;


-- ==================================================
-- 1. DISPLAY EXISTING REGISTRATION RECORDS
-- ==================================================

SELECT * FROM Registrations;


-- ==================================================
-- 2. DISPLAY THE SELECTED REGISTRATION
-- ==================================================

SELECT *
FROM Registrations
WHERE RegistrationID = 2;


-- ==================================================
-- 3. START TRANSACTION
-- ==================================================

START TRANSACTION;


-- ==================================================
-- 4. UPDATE REGISTRATION SCORE
-- ==================================================

UPDATE Registrations
SET Score = 90
WHERE RegistrationID = 2;


-- ==================================================
-- 5. VERIFY UPDATED REGISTRATION
-- ==================================================

SELECT *
FROM Registrations
WHERE RegistrationID = 2;


-- ==================================================
-- 6. COMMIT THE TRANSACTION
-- ==================================================

COMMIT;


-- ==================================================
-- 7. VERIFY PERMANENTLY SAVED CHANGES
-- ==================================================

SELECT *
FROM Registrations
WHERE RegistrationID = 2;


-- ==================================================
-- END OF ACTIVITY 05
-- ==================================================