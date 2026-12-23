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
-- ACTIVITY: 13 - USING ALL WITH A SUBQUERY
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To compare a value against every value returned
-- by a subquery using the ALL operator.
-- ==================================================


-- 1. Display students whose CGPA is greater than ALL students in Mathematics
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'Mathematics'
);

-- 2. Display registrations whose score is greater than ALL scores in ProgramID 102
--    (IS NOT NULL excludes missing scores so ALL evaluates properly)
SELECT RegistrationID, StudentID, ProgramID, Score
FROM Registrations
WHERE Score > ALL (
    SELECT Score
    FROM Registrations
    WHERE ProgramID = 102
      AND Score IS NOT NULL
);

-- 3. Display training programmes with fee greater than ALL programmes by Anu Joseph
SELECT ProgramID, ProgramName, Trainer, Fee
FROM TrainingPrograms
WHERE Fee > ALL (
    SELECT Fee
    FROM TrainingPrograms
    WHERE Trainer = 'Anu Joseph'
);


-- ==================================================
-- END OF ACTIVITY 13
-- ==================================================