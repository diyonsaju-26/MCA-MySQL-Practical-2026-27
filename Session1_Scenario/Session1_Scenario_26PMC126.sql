/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Session 1 Scenario
Topic        : Database Creation
Purpose      : Database Design and Implementation from a Scenario
Author       : Diyon Saju
Date         : 06-12-2026
--------------------------------------------------
*/

# Step 1
-- Database Creation
-- Create the database named citycare_db.
-- Select the database for use.

CREATE DATABASE citycare_db;

USE citycare_db;
# Step 2
-- Entity Identification and Table Design
-- The database contains four main tables:
-- 1. department - Stores department details.
-- 2. doctor - Stores doctor details.
-- 3. patient - Stores patient details.
-- 4. appointment - Stores appointment details.

# Step 3
-- Create the department table
CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);
-- Create the doctor table
CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    medical_registration_number VARCHAR(50) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);
-- Create the patient table
CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,
    CHECK (blood_group IN ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);
-- Create the appointment table
CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
);
# Step 4
-- Verify the database structure.

SHOW TABLES;

DESCRIBE department;

DESCRIBE doctor;

DESCRIBE patient;

DESCRIBE appointment;

# Step 5
-- Insert records into the department table.

INSERT INTO department (department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3);
-- Insert records into the doctor table.

INSERT INTO doctor
(medical_registration_number, full_name, specialization, email, department_id)
VALUES
('MED001', 'John Mathew', 'Cardiologist', 'john@citycare.com', 1),
('MED002', 'Anita Thomas', 'Pediatrician', 'anita@citycare.com', 2);

-- Insert records into the patient table.

INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Arun Kumar', '2000-05-15', '9876543210', 'A+'),
('Meera Joseph', '1998-08-20', '9876543211', 'O+');

-- Insert records into the appointment table.

INSERT INTO appointment
(appointment_date, appointment_time, doctor_id, patient_id)
VALUES
('2026-12-10', '10:00:00', 1, 1),
('2026-12-11', '11:30:00', 2, 2);
# Step 6
-- Test the constraints by attempting invalid insertions.

-- 1. Try to insert a doctor with a department_id that does not exist.
-- Expected error: Foreign key constraint violation.

INSERT INTO doctor
(medical_registration_number, full_name, specialization, email, department_id)
VALUES
('MED003', 'David Thomas', 'Surgeon', 'david@citycare.com', 99);

-- 2. Try to insert a patient with an invalid blood group.
-- Expected error: CHECK constraint violation.

INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Rahul Das', '2001-04-12', '9876543212', 'C+');

-- 3. Try to insert two patients with the same phone number.
-- Expected error: UNIQUE constraint violation.

INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Peter Paul', '1999-06-10', '9876543213', 'B+');

INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Kevin Roy', '2000-09-15', '9876543213', 'AB+');

-- 4. Try to insert a doctor without providing a name.
-- Expected error: NOT NULL constraint violation.

INSERT INTO doctor
(medical_registration_number, specialization, email, department_id)
VALUES
('MED004', 'Dermatologist', 'test@citycare.com', 1);


