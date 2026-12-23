-- CO2: DATABASE SETUP

/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 1
Topic        : Inserting Records into Tables
Purpose      : Inserting student, training programme
               and registration details
Author       : Joel Baby Jacob
Date         : 14-12-2026
--------------------------------------------------
*/

CREATE DATABASE IF NOT EXISTS college_db;

USE college_db;

-- Table 1: Students

CREATE TABLE IF NOT EXISTS Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(60) NOT NULL,
    Gender VARCHAR(10),
    Department VARCHAR(30),
    Semester INT,
    CGPA DECIMAL(3,2),
    City VARCHAR(50)
);

-- Table 2: Training Programs

CREATE TABLE IF NOT EXISTS TrainingPrograms (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(60),
    Fee DECIMAL(10,2),
    Duration INT
);

-- Table 3: Registrations

CREATE TABLE IF NOT EXISTS Registrations (
    RegistrationID INT PRIMARY KEY,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(20),
    Score DECIMAL(5,2),
    FOREIGN KEY (StudentID)
        REFERENCES Students(StudentID),
    FOREIGN KEY (ProgramID)
        REFERENCES TrainingPrograms(ProgramID)
);

-- Table 4: ScholarshipStudents

CREATE TABLE IF NOT EXISTS ScholarshipStudents (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(60),
    Department VARCHAR(30),
    CGPA DECIMAL(3,2)
);

-- Verify tables

SHOW TABLES;

-- Insert details of at least 10 students into the Students table.

INSERT INTO Students
(StudentID, StudentName, Department, City, CGPA)
VALUES
(1, 'Arun Kumar', 'MCA', 'Kottayam', 8.50),
(2, 'Anjali S', 'MBA', 'Idukki', 9.00),
(3, 'Rahul P', 'BCA', 'Ernakulam', 7.80),
(4, 'Meera Joseph', 'MCA', 'Kottayam', 8.90),
(5, 'Vishnu R', 'BBA', 'Munnar', 7.50),
(6, 'Sneha K', 'MBA', 'Idukki', 8.20),
(7, 'Akhil Thomas', 'BCA', 'Kochi', 8.00),
(8, 'Diya M', 'MCA', 'Alappuzha', 9.20),
(9, 'Nikhil B', 'BBA', 'Kottayam', 7.90),
(10, 'Anu Maria', 'MCA', 'Ernakulam', 8.70);

SELECT * FROM Students;

-- Insert details of at least 4 training programmes into the TrainingPrograms table.

INSERT INTO TrainingPrograms
(ProgramID, ProgramName, Duration, Fee)
VALUES
(101, 'Python Programming', 3, 5000),
(102, 'Web Development', 4, 7000),
(103, 'Data Science', 6, 12000),
(104, 'Digital Marketing', 2, 4000);

select * from trainingprograms;

-- Insert at least 12 student registrations into the Registrations table.

INSERT INTO registrations
(RegistrationID, StudentID, ProgramID, RegistrationDate, Status)
VALUES
(1, 1, 101, '2026-01-05', 'Registered'),
(2, 2, 102, '2026-01-06', 'Completed'),
(3, 3, 103, '2026-01-07', 'Registered'),
(4, 4, 101, '2026-01-08', 'Cancelled'),
(5, 5, 104, '2026-01-09', 'Completed'),
(6, 6, 102, '2026-01-10', 'Registered'),
(7, 7, 103, '2026-01-11', 'Cancelled'),
(8, 8, 101, '2026-01-12', 'Registered'),
(9, 9, 104, '2026-01-13', 'Completed'),
(10, 10, 102, '2026-01-14', 'Registered'),
(11, 1, 103, '2026-01-15', 'Completed'),
(12, 3, 104, '2026-01-16', 'Cancelled');

select * from registrations;

-- Ensure that the inserted records contain different departments, cities, CGPAs, programme fees and registration statuses.
SELECT * FROM Students;
SELECT * FROM trainingprograms;
SELECT * FROM registrations;

-- ==================================================
-- 7. VERIFY TOTAL NUMBER OF RECORDS
-- ==================================================

SELECT COUNT(*) AS Total_Students
FROM Students;

SELECT COUNT(*) AS Total_Training_Programs
FROM TrainingPrograms;

SELECT COUNT(*) AS Total_Registrations
FROM Registrations;


-- ==================================================
-- 8. VERIFY REGISTRATION STATUS
-- ==================================================

SELECT Status, COUNT(*) AS Total
FROM Registrations
GROUP BY Status;


-- ==================================================
-- END OF ACTIVITY 01
-- ==================================================

