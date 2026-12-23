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
-- ACTIVITY: 17 - USING OR
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To retrieve records satisfying at least one of
-- multiple conditions using OR.
-- ==================================================


-- 1. Display students belonging to either MCA or MBA department
SELECT * FROM Students
WHERE Department = 'MCA' OR Department = 'MBA';

-- 2. Display students from either Kottayam or Idukki
SELECT * FROM Students
WHERE City = 'Kottayam' OR City = 'Idukki';

-- 3. Display students whose CGPA > 8.5 OR Semester is 4
SELECT * FROM Students
WHERE CGPA > 8.5 OR Semester = 4;

-- 4. Display registrations whose status is either Registered OR Completed
SELECT * FROM Registrations
WHERE Status = 'Registered' OR Status = 'Completed';


-- ==================================================
-- END OF ACTIVITY 17
-- ==================================================