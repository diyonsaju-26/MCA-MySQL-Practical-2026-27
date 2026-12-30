/*
--------------------------------------------------
Course       : MySQL Practical
Session      : CO2 - Activity 00
Topic        : CREATE TABLE
Purpose      : Creating Required Tables for College
               Training and Placement Management System
Author       : Diyon Saju
Date         : 14-12-2026
--------------------------------------------------
*/

-- Step 1: Select the existing database

USE college_db;

-- Step 2: Create Students table

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Semester INT,
    CGPA DECIMAL(3,2),
    City VARCHAR(50)
);

-- Step 3: Create TrainingPrograms table

CREATE TABLE TrainingPrograms (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(100),
    Fee DECIMAL(10,2),
    Duration VARCHAR(30)
);

-- Step 4: Create Registrations table

CREATE TABLE Registrations (
    RegistrationID INT PRIMARY KEY,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(20),
    Score DECIMAL(5,2),

    CONSTRAINT fk_registration_student
    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),

    CONSTRAINT fk_registration_program
    FOREIGN KEY (ProgramID)
    REFERENCES TrainingPrograms(ProgramID)
);

-- Step 5: Create ScholarshipStudents table

CREATE TABLE ScholarshipStudents (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Department VARCHAR(50),
    CGPA DECIMAL(3,2)
);

-- Step 6: Verify all tables

SHOW TABLES;

-- Step 7: Verify table structures

DESCRIBE Students;
DESCRIBE TrainingPrograms;
DESCRIBE Registrations;
DESCRIBE ScholarshipStudents;