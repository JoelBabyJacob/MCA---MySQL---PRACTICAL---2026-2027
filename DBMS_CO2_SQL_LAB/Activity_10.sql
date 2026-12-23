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
-- ACTIVITY: 10 - COMPARISON OPERATORS
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To filter records using SQL comparison operators:
-- >, <, =, <>, >=, <=.
-- ==================================================


-- 1. Display students whose CGPA is greater than 8.0
SELECT * FROM Students
WHERE CGPA > 8.0;

-- 2. Display students whose CGPA is less than 6.0
SELECT * FROM Students
WHERE CGPA < 6.0;

-- 3. Display students whose CGPA is equal to 8.5
SELECT * FROM Students
WHERE CGPA = 8.5;

-- 4. Display students whose CGPA is not equal to 7.0
SELECT * FROM Students
WHERE CGPA <> 7.0;

-- 5. Display students whose CGPA is greater than or equal to 7.0
SELECT * FROM Students
WHERE CGPA >= 7.0;

-- 6. Display students whose CGPA is less than or equal to 6.5
SELECT * FROM Students
WHERE CGPA <= 6.5;

-- 7. Display training programmes whose fees are greater than Rs. 5,000
SELECT * FROM TrainingPrograms
WHERE Fee > 5000;

-- 8. Display registrations where the score is less than 50
SELECT * FROM Registrations
WHERE Score < 50;


-- ==================================================
-- END OF ACTIVITY 10
-- ==================================================