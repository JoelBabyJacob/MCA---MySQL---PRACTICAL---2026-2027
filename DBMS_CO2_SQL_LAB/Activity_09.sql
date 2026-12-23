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
-- ACTIVITY: 09 - USING DISTINCT
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To retrieve unique values and combinations from
-- tables using the DISTINCT keyword.
-- ==================================================


-- 1. Display distinct departments in Students
SELECT DISTINCT Department
FROM Students;

-- 2. Display distinct cities from which students come
SELECT DISTINCT City
FROM Students;

-- 3. Display distinct registration statuses
SELECT DISTINCT Status
FROM Registrations;

-- 4. Display distinct semesters in Students
SELECT DISTINCT Semester
FROM Students;

-- 5. Display unique combinations of Department and City
SELECT DISTINCT Department, City
FROM Students;

-- 6. Display distinct training programmes for which students registered
SELECT DISTINCT ProgramID
FROM Registrations;


-- ==================================================
-- END OF ACTIVITY 09
-- ==================================================