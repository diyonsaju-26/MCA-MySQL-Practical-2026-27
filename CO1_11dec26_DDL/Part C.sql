/*
--------------------------------------------------
Course       : MySQL Practical
Session      : 13A - Extended DDL Assignment
Topic        : TRUNCATE TABLE
Purpose      : Removing Records from Tables
Author       : Diyon Saju
Date         : 13-12-2026
--------------------------------------------------
*/
USE college_db;
#Q13

CREATE TABLE department_copy AS
SELECT * FROM department;
SELECT * FROM department_copy;
INSERT INTO department_copy
(department_id, department_name)
VALUES
(101, 'Physics'),
(102, 'Chemistry'),
(103, 'Mathematics');
SELECT * FROM department_copy;
TRUNCATE TABLE department_copy;
SELECT COUNT(*) FROM department_copy;
/*Q14

1. TRUNCATE is generally faster than DELETE
   when removing all records.

2. TRUNCATE does not support the WHERE clause,
   whereas DELETE supports the WHERE clause.

3. TRUNCATE resets the AUTO_INCREMENT counter,
   whereas DELETE does not reset it automatically.

4. TRUNCATE cannot be rolled back in MySQL.

5. DELETE can be rolled back before COMMIT
   when using a transactional storage engine.
*/