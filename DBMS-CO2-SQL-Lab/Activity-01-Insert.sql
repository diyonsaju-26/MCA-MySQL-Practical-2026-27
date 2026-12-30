/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 01
Topic        : INSERT INTO
Purpose      : Inserting Student, Training Programme
               and Student Registration Records
Author       : Diyon Saju
Date         : 14-12-2026
--------------------------------------------------
*/

USE college_db;

-- Activity 1: Inserting Records into Tables

-- Step 1: Insert at least 10 student records

INSERT INTO Students
(StudentID, StudentName, Gender, Department, Semester, CGPA, City)
VALUES
(101, 'Alen Thomas', 'Male', 'MCA', 2, 8.50, 'Kottayam'),
(102, 'Anu Maria', 'Female', 'MCA', 2, 8.20, 'Idukki'),
(103, 'Arun Kumar', 'Male', 'BCA', 4, 7.40, 'Ernakulam'),
(104, 'Meera Joseph', 'Female', 'MBA', 2, 8.70, 'Kottayam'),
(105, 'Rahul Raj', 'Male', 'BCA', 4, 6.80, 'Pathanamthitta'),
(106, 'Sneha Paul', 'Female', 'MCA', 2, 9.10, 'Idukki'),
(107, 'Nikhil Das', 'Male', 'MBA', 3, 7.60, 'Kochi'),
(108, 'Anjali S', 'Female', 'BCA', 3, 8.00, 'Kottayam'),
(109, 'Vishnu Mohan', 'Male', 'MCA', 2, 6.50, 'Thrissur'),
(110, 'Diya Thomas', 'Female', 'MBA', 4, 8.90, 'Ernakulam');

-- Verify student records

SELECT * FROM Students;


-- Step 2: Insert at least 4 training programmes

INSERT INTO TrainingPrograms
(ProgramID, ProgramName, Trainer, Fee, Duration)
VALUES
(201, 'Python Programming', 'John Mathew', 5000, '30 Days'),
(202, 'Java Programming', 'Anil Kumar', 6000, '45 Days'),
(203, 'Web Development', 'Mary Thomas', 4500, '30 Days'),
(204, 'Data Science', 'John Mathew', 8000, '60 Days');

-- Verify training programme records

SELECT * FROM TrainingPrograms;


-- Step 3: Insert at least 12 student registrations

INSERT INTO Registrations
(RegistrationID, StudentID, ProgramID, RegistrationDate, Status, Score)
VALUES
(301, 101, 201, '2026-12-01', 'Registered', NULL),
(302, 102, 202, '2026-12-02', 'Completed', 85),
(303, 103, 203, '2026-12-03', 'Registered', NULL),
(304, 104, 204, '2026-12-04', 'Completed', 90),
(305, 105, 201, '2026-12-05', 'Cancelled', NULL),
(306, 106, 202, '2026-12-06', 'Completed', 95),
(307, 107, 203, '2026-12-07', 'Registered', NULL),
(308, 108, 204, '2026-12-08', 'Completed', 78),
(309, 109, 201, '2026-12-09', 'Cancelled', NULL),
(310, 110, 202, '2026-12-10', 'Completed', 88),
(311, 101, 203, '2026-12-11', 'Registered', NULL),
(312, 103, 204, '2026-12-12', 'Completed', 82);

-- Verify registration records

SELECT * FROM Registrations;


-- Step 4: Verify total number of inserted records

SELECT COUNT(*) AS TotalStudents FROM Students;

SELECT COUNT(*) AS TotalPrograms FROM TrainingPrograms;

SELECT COUNT(*) AS TotalRegistrations FROM Registrations;