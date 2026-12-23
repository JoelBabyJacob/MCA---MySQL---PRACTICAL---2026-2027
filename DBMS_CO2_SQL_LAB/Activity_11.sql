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
-- ACTIVITY: 11 - USING BETWEEN
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To filter records within inclusive value ranges
-- using BETWEEN ... AND.
-- ==================================================


-- 1. Students whose CGPA is between 7.0 and 8.5
SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 8.5;

-- 2. Students whose CGPA is between 6.0 and 7.5
SELECT * FROM Students
WHERE CGPA BETWEEN 6.0 AND 7.5;

-- 3. Training programmes whose fees are between Rs. 3,000 and Rs. 8,000
SELECT * FROM TrainingPrograms
WHERE Fee BETWEEN 3000 AND 8000;

-- 4. Registrations with scores between 60 and 80
SELECT * FROM Registrations
WHERE Score BETWEEN 60 AND 80;

-- 5. Students whose semester is between 2 and 4
SELECT * FROM Students
WHERE Semester BETWEEN 2 AND 4;


-- ==================================================
-- END OF ACTIVITY 11
-- ==================================================