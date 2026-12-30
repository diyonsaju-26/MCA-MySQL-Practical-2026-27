/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 02
Topic        : UPDATE
Purpose      : Modifying Student Details, Training
               Programme Fees and Registration Records
Author       : Diyon Saju
Date         : 14-12-2026
--------------------------------------------------
*/

-- Activity 2: Updating Existing Records


-- 1. Change the city of a student whose StudentID is specified

UPDATE Students
SET City = 'Alappuzha'
WHERE StudentID = 101;

-- Verify the updated city

SELECT * FROM Students
WHERE StudentID = 101;


-- 2. Update the CGPA of a particular student

UPDATE Students
SET CGPA = 8.00
WHERE StudentID = 103;

-- Verify the updated CGPA

SELECT * FROM Students
WHERE StudentID = 103;


-- 3. Increase the fee of a selected training programme by 10%

UPDATE TrainingPrograms
SET Fee = Fee * 1.10
WHERE ProgramID = 201;

-- Verify the updated programme fee

SELECT * FROM TrainingPrograms
WHERE ProgramID = 201;


-- 4. Change the status of a student's registration
-- from Registered to Completed

UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 301
AND Status = 'Registered';

-- Verify the updated registration status

SELECT * FROM Registrations
WHERE RegistrationID = 301;


-- 5. Update the scores of all students registered
-- for a particular training programme

UPDATE Registrations
SET Score = 90
WHERE ProgramID = 202;

-- Verify the updated scores

SELECT * FROM Registrations
WHERE ProgramID = 202;


-- 6. Update the status of all registrations
-- belonging to a particular training programme

UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 203;

-- Verify the updated registration status

SELECT * FROM Registrations
WHERE ProgramID = 203;


-- Final verification of all updated records

SELECT * FROM Students;

SELECT * FROM TrainingPrograms;

SELECT * FROM Registrations;