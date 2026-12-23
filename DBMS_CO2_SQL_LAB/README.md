# DBMS-CO2-SQL-Lab

**Student:** JOEL BABY JACOB  
**Register Number:** 26PMC134    
**Programme:** Master of Computer Applications (MCA)  
**Module:** CO2 – DML Commands and Basic SELECT Statements  
**Database:** `college_db` (MySQL 8.0 / MySQL Workbench)

## Scenario
**College Student Training and Placement Management System** — A continuous real-world scenario managing student records, training programmes, registrations, and scholarship eligibility across 20 practical SQL activities.

## Database Tables Used
- `Students` (`StudentID`, `StudentName`, `Gender`, `Department`, `Semester`, `CGPA`, `City`)
- `TrainingPrograms` (`ProgramID`, `ProgramName`, `Trainer`, `Fee`, `Duration`)
- `Registrations` (`RegistrationID`, `StudentID`, `ProgramID`, `RegistrationDate`, `Status`, `Score`)
- `ScholarshipStudents` (`StudentID`, `StudentName`, `Department`, `CGPA`)

## Activity Files
| Day | File Name | Topic |
| :--- | :--- | :--- |
| Setup | `CO2-Database-Setup.sql` | Table creation & foreign keys |
| 01 | `Day-01-Insert.sql` | INSERT statements |
| 02 | `Day-02-Update.sql` | UPDATE statements |
| 03 | `Day-03-Delete.sql` | DELETE statements & referential integrity |
| 04 | `Day-04-Insert-Subquery.sql` | INSERT using subquery |
| 05 | `Day-05-Commit.sql` | Transaction management: COMMIT |
| 06 | `Day-06-Rollback.sql` | Transaction management: ROLLBACK |
| 07 | `Day-07-Simple-Select.sql` | Basic SELECT & aliases |
| 08 | `Day-08-Arithmetic.sql` | Arithmetic operators |
| 09 | `Day-09-Distinct.sql` | DISTINCT |
| 10 | `Day-10-Comparison.sql` | Comparison operators |
| 11 | `Day-11-Between.sql` | BETWEEN |
| 12 | `Day-12-In.sql` | IN |
| 13 | `Day-13-All.sql` | ALL with subquery |
| 14 | `Day-14-Like.sql` | LIKE pattern matching |
| 15 | `Day-15-Null.sql` | IS NULL / IS NOT NULL |
| 16 | `Day-16-And.sql` | Logical AND |
| 17 | `Day-17-Or.sql` | Logical OR |
| 18 | `Day-18-Not.sql` | Logical NOT |
| 19 | `Day-19-Combined-Queries.sql` | Combined logical operators |
| 20 | `Day-20-Placement-Challenge.sql` | Consolidated Placement Officer's Report |

## How to Run
1. Open **MySQL Workbench**.
2. Execute `CO2-Database-Setup.sql` once to create the four CO2 tables inside `college_db`.
3. Run each activity file (`Day-01-Insert.sql` through `Day-20-Placement-Challenge.sql`) sequentially.
