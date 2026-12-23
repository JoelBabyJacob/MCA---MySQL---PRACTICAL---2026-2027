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
-- ACTIVITY: 19 - COMBINING LOGICAL OPERATORS
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To combine AND, OR, NOT, comparison operators, and
-- parentheses to handle operator precedence.
-- ==================================================


-- 1. Display MCA students whose CGPA > 8.0 AND in Semester 2 or Semester 4
SELECT * FROM Students
WHERE Department = 'MCA'
  AND CGPA > 8.0
  AND (Semester = 2 OR Semester = 4);

-- 2. Display students who belong to MCA or MBA AND have CGPA > 7.5
SELECT * FROM Students
WHERE (Department = 'MCA' OR Department = 'MBA')
  AND CGPA > 7.5;

-- 3. Display registrations that are Completed with Score > 70
--    OR Registered with Score > 80
SELECT * FROM Registrations
WHERE (Status = 'Completed' AND Score > 70)
   OR (Status = 'Registered' AND Score > 80);

-- 4. Display students who are NOT from Kottayam AND have CGPA > 7.0
SELECT * FROM students
WHERE NOT (City = 'Kottayam')
  AND CGPA > 7.0;

-- 5. Display students whose CGPA is between 7.0 and 9.0
--    AND who belong to either MCA or MBA
SELECT * FROM Students
WHERE (CGPA BETWEEN 7.0 AND 9.0)
  AND (Department = 'MCA' OR Department = 'MBA');


-- ==================================================
-- END OF ACTIVITY 19
-- ==================================================