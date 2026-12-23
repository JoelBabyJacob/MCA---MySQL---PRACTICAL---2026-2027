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
-- MODULE: CO2 - LOGICAL OPERATORS
-- ACTIVITY: 16 - USING AND
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To filter records that satisfy all specified
-- conditions simultaneously using AND.
-- ==================================================


-- 1. Display students whose CGPA > 7.5 AND department is MCA
SELECT * FROM Students
WHERE CGPA > 7.5 AND Department = 'MCA';

-- 2. Display students whose CGPA > 8.0 AND Semester is 2
SELECT * FROM Students
WHERE CGPA > 8.0 AND Semester = 2;

-- 3. Display students from Kottayam AND CGPA > 7.0
SELECT * FROM Students
WHERE City = 'Kottayam' AND CGPA > 7.0;

-- 4. Display registrations whose status is Completed AND Score > 70
SELECT * FROM Registrations
WHERE Status = 'Completed' AND Score > 70;


-- ==================================================
-- END OF ACTIVITY 16
-- ==================================================-- 