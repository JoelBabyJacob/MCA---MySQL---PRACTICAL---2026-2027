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
-- MODULE: CO2 - CONSOLIDATED CHALLENGE
-- ACTIVITY: 20 - PLACEMENT OFFICER'S REPORT
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To independently combine DML, TCL, and SELECT
-- statements to generate a placement eligibility report.
-- ==================================================


-- 1. Display all students belonging to MCA and MBA
SELECT * FROM Students
WHERE Department IN ('MCA', 'MBA');

-- 2. Identify students with CGPA above 8.0
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA > 8.0;

-- 3. Identify students whose CGPA is higher than every student in BCA
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);

-- 4. Display students from Kottayam, Idukki and Ernakulam
SELECT * FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');

-- 5. Display students whose names start with 'A' and CGPA is above 7.0
SELECT * FROM Students
WHERE StudentName LIKE 'A%'
  AND CGPA > 7.0;

-- 6. Display students with CGPA between 7.0 and 9.0 excluding Kottayam
SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
  AND City <> 'Kottayam';

-- 7. Identify students who completed training and obtained scores above 75
SELECT * FROM Registrations
WHERE Status = 'Completed'
  AND Score > 75;

-- 8. Identify registrations that have not yet received scores
SELECT * FROM Registrations
WHERE Score IS NULL;

-- 9. Calculate training fee after applying a 10% discount
SELECT ProgramID, ProgramName, Fee,
       (Fee * 0.90) AS Discounted_Fee
FROM TrainingPrograms;

-- 10. Insert eligible students (CGPA >= 8.0) into ScholarshipStudents
--     using a subquery (NOT EXISTS prevents duplicate primary keys)
INSERT INTO ScholarshipStudents (StudentID, StudentName, Department, CGPA)
SELECT S.StudentID, S.StudentName, S.Department, S.CGPA
FROM Students S
WHERE S.CGPA >= 8.0
  AND NOT EXISTS (
      SELECT 1
      FROM ScholarshipStudents SS
      WHERE SS.StudentID = S.StudentID
  );

SELECT * FROM ScholarshipStudents;

-- 11. Update the status of a selected registration
UPDATE registrations
SET Status = 'Completed'
WHERE RegistrationID = 10;

SELECT * FROM Registrations
WHERE RegistrationID = 10;

-- 12. Delete cancelled registrations (Safe Update Mode compatible)
DELETE FROM Registrations
WHERE Status = 'Cancelled'
  AND RegistrationID > 0;

SELECT * FROM Registrations
WHERE Status = 'Cancelled';

-- 13. Demonstrate a transaction using COMMIT
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 250.00
WHERE ProgramID = 104;

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 104;

COMMIT;

-- 14. Demonstrate another transaction using ROLLBACK
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = 100.00
WHERE ProgramID = 104;

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 104;

ROLLBACK;

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 104;


-- ==================================================
-- END OF ACTIVITY 20
-- ==================================================