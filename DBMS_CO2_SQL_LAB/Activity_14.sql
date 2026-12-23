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
-- ACTIVITY: 14 - USING LIKE
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To perform pattern matching on text columns using
-- LIKE with wildcards % and _.
-- ==================================================


-- 1. Display students whose names begin with 'A'
SELECT * FROM Students
WHERE StudentName LIKE 'A%';

-- 2. Display students whose names end with 'a'
SELECT * FROM Students
WHERE StudentName LIKE '%a';

-- 3. Display students whose names contain the sequence 'an'
SELECT * FROM Students
WHERE StudentName LIKE '%an%';

-- 4. Display students whose names have 'a' as the second character
SELECT * FROM Students
WHERE StudentName LIKE '_a%';

-- 5. Display training programmes whose names contain 'Data Science'
SELECT * FROM TrainingPrograms
WHERE ProgramName LIKE '%Data Science';

-- 6. Display students whose names contain exactly five characters
SELECT * FROM Students
WHERE StudentName LIKE '_____';


-- ==================================================
-- END OF ACTIVITY 14
-- ==================================================