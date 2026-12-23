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
-- MODULE: CO2 - BASIC SELECT STATEMENTS
-- ACTIVITY: 15 - USING IS NULL AND IS NOT NULL
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To identify records with missing (NULL) and
-- available (NOT NULL) values.
-- ==================================================


-- Optional: If you want to see a row in Query 1,
-- uncomment the line below to set one student's City to NULL.
-- UPDATE Students SET City = NULL WHERE StudentID = 109;

-- 1. Display students whose City is NULL
SELECT * FROM Students
WHERE City IS NULL;

-- 2. Display students whose City is NOT NULL
SELECT * FROM Students
WHERE City IS NOT NULL;

-- 3. Display registrations whose Score is NULL
SELECT * FROM Registrations
WHERE Score IS NULL;

-- 4. Display registrations whose Score is NOT NULL
SELECT * FROM Registrations
WHERE Score IS NOT NULL;

-- 5. Display students whose CGPA is NULL (if such records exist)
SELECT * FROM Students
WHERE CGPA IS NULL;


-- ==================================================
-- END OF ACTIVITY 15
-- ==================================================