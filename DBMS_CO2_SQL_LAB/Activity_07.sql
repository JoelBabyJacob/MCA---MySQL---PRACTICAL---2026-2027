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
-- ACTIVITY: 07 - SIMPLE SELECT STATEMENTS
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To retrieve full and selected column data from
-- database tables using SELECT, FROM, * and AS.
-- ==================================================


-- 1. Display all records from the Students table
SELECT * FROM Students;

-- 2. Display all records from the TrainingPrograms table
SELECT * FROM TrainingPrograms;

-- 3. Display all records from the Registrations table
SELECT * FROM Registrations;

-- 4. Display only StudentName, Department and CGPA
SELECT StudentName, Department, CGPA
FROM Students;

-- 5. Display only ProgramName and Fee
SELECT ProgramName, Fee
FROM TrainingPrograms;

-- 6. Display StudentID, ProgramID and Status
SELECT StudentID, ProgramID, Status
FROM Registrations;

-- 7. Display student names and CGPAs using column aliases
SELECT StudentName AS Name_Of_Student,
       CGPA AS Academic_CGPA
FROM Students;


-- ==================================================
-- END OF ACTIVITY 07
-- ==================================================