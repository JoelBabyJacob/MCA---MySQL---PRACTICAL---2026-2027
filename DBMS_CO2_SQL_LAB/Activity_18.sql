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
-- ACTIVITY: 18 - USING NOT
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To exclude records matching specific conditions
-- using the NOT operator.
-- ==================================================


-- 1. Display all students who do NOT belong to the MCA department
SELECT * FROM Students
WHERE NOT Department = 'MCA';

-- 2. Display registrations whose status is NOT Cancelled
SELECT * FROM Registrations
WHERE NOT Status = 'Cancelled';

-- 3. Display students whose CGPA is NOT between 6.0 and 8.0
SELECT * FROM Students
WHERE CGPA NOT BETWEEN 6.0 AND 8.0;

-- 4. Display students who are NOT from Kottayam or Idukki
SELECT * FROM Students
WHERE City NOT IN ('Kottayam', 'Idukki');

-- 5. Display training programmes whose fees are NOT between Rs. 3,000 and Rs. 8,000
SELECT * FROM TrainingPrograms
WHERE Fee NOT BETWEEN 3000 AND 8000;


-- ==================================================
-- END OF ACTIVITY 18
-- ==================================================