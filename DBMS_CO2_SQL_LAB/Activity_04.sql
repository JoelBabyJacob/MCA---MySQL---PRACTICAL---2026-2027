-- ==================================================
-- COLLEGE TRAINING AND PLACEMENT MANAGEMENT SYSTEM
-- DML COMMANDS AND BASIC SELECT STATEMENTS
-- Student: JOEL BABY JACOB
-- Register Number: 26PMC134
-- Programme: MCA
-- ==================================================


-- ==================================================
-- PROJECT: COLLEGE TRAINING AND PLACEMENT MANAGEMENT
-- DATABASE: college_db
-- ACTIVITY: 04 - INSERTING RECORDS USING SUBQUERY
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To identify students eligible for scholarship
-- consideration and insert their details into the
-- ScholarshipStudents table using a subquery.
-- Eligibility Criteria: CGPA >= 8.0
-- ==================================================


-- ==================================================
-- 1. DISPLAY ELIGIBLE STUDENTS
-- ==================================================

-- Display students having CGPA greater than
-- or equal to 8.0.

SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0;


-- ==================================================
-- 2. INSERT ELIGIBLE STUDENTS USING SUBQUERY
-- ==================================================

-- Insert eligible students into ScholarshipStudents.

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0;


-- ==================================================
-- 3. DISPLAY SCHOLARSHIP STUDENTS
-- ==================================================

-- Verify the inserted scholarship records.

SELECT * FROM ScholarshipStudents;


-- ==================================================
-- 4. UPDATE CGPA OF A STUDENT
-- ==================================================

-- Update the CGPA of student 105 from 7.90 to 8.10.
-- This makes the student eligible for scholarship.

UPDATE Students
SET CGPA = 8.10
WHERE StudentID = 5;


-- Verify the updated CGPA.

SELECT StudentID, StudentName, CGPA
FROM Students
WHERE StudentID = 5;


-- ==================================================
-- 5. INSERT NEWLY ELIGIBLE STUDENTS
-- ==================================================

-- Insert newly eligible students into the
-- ScholarshipStudents table.
-- NOT EXISTS prevents duplicate StudentID records.

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT S.StudentID, S.StudentName, S.Department, S.CGPA
FROM Students S
WHERE S.CGPA >= 8.0
AND NOT EXISTS (
    SELECT 1
    FROM ScholarshipStudents SS
    WHERE SS.StudentID = S.StudentID
);


-- ==================================================
-- 6. DISPLAY ALL SCHOLARSHIP STUDENTS
-- ==================================================

SELECT * FROM ScholarshipStudents;


-- ==================================================
-- 7. VERIFY TOTAL SCHOLARSHIP STUDENTS
-- ==================================================

SELECT COUNT(*) AS Total_Scholarship_Students
FROM ScholarshipStudents;


-- ==================================================
-- 8. FINAL VERIFICATION
-- ==================================================

-- Display all students.

SELECT * FROM Students;

-- Display all scholarship students.

SELECT * FROM ScholarshipStudents;


-- ==================================================
-- END OF ACTIVITY 04
-- ==================================================