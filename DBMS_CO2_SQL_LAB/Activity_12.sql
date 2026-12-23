-- ============================================================================
-- Student Name    : JOEL BABY JACOB
-- Register Number : 26PMC134
-- Programme       : Master of Computer Applications (MCA)
-- Module          : CO2 - DML Commands and Basic SELECT Statements
-- Activity        : Activity 12
-- Database        : college_db
-- Tables Used     : Students, TrainingPrograms, Registrations
-- Objective       : Retrieve and filter records using basic SELECT statements
--                   and conditional operators on college_db tables.
-- ============================================================================

USE college_db;

-- 1. Display Students in MCA, MBA or BCA
SELECT * FROM students
WHERE Department IN ('MCA', 'MBA', 'BCA');

-- 2. Display Students from Kottayam, Idukki or Ernakulam
SELECT * FROM students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');

-- 3.Display Registrations that are Registered or Completed
SELECT * FROM registrations
WHERE Status IN ('Registered', 'Completed');

-- 4. Display Programmes by either of two trainers
SELECT * FROM trainingprograms
WHERE Trainer IN ('Anu Joseph', 'John Mathew');

-- 5. Display Students in Semester 2, 3 or 4
SELECT * FROM students
WHERE Semester IN (2, 3, 4);