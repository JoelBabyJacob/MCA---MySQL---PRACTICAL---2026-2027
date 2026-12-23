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
-- ACTIVITY: 08 - ARITHMETIC OPERATORS
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To calculate revised training fees and student
-- performance metrics using +, -, * and /.
-- ==================================================


-- 1. Programme fee with additional Rs. 500 administrative charge
SELECT ProgramID, ProgramName, Fee,
       (Fee + 500) AS Fee_With_Admin_Charge
FROM TrainingPrograms;

-- 2. Programme fee after a 10% increase
SELECT ProgramID, ProgramName, Fee,
       (Fee * 1.10) AS Fee_After_10_Percent_Increase
FROM TrainingPrograms;

-- 3. Programme fee after a 15% discount
SELECT ProgramID, ProgramName, Fee,
       (Fee - (Fee * 0.15)) AS Fee_After_15_Percent_Discount
FROM TrainingPrograms;

-- 4. Student CGPA multiplied by 10 as percentage equivalent
SELECT StudentID, StudentName, CGPA,
       (CGPA * 10) AS Percentage_Equivalent
FROM Students;

-- 5. Student CGPA and difference between CGPA and 8.0
SELECT StudentID, StudentName, CGPA,
       (CGPA - 8.0) AS Difference_From_8
FROM Students;

-- 6. Registration score increased by 5 bonus marks
SELECT RegistrationID, StudentID, ProgramID, Score,
       (Score + 5) AS Score_With_Bonus
FROM Registrations;

-- 7. Remaining fee after deducting Rs. 1,000 advance payment
SELECT ProgramID, ProgramName, Fee,
       (Fee - 1000) AS Remaining_Fee
FROM TrainingPrograms;


-- ==================================================
-- END OF ACTIVITY 08
-- ==================================================