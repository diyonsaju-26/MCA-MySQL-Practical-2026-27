/*
Follow Up Exercise
Topic: Managing and Querying the College Database
Purpose: Insert, update and delete records, modify 
table structures and retrieve data
Author       : Diyon Saju
Date         : 02-12-2026
*/

-- PART A
USE college_db;
INSERT INTO department (department_name, building)
VALUES
('Science', 'Block C'),
('Arts', 'Block D');
INSERT INTO student (student_name, email, age, admission_date, department_id) 
VALUES 
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);

INSERT INTO course (course_name, course_code, course_duration, course_fee, course_status) 
VALUES 
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

SELECT * FROM course;

-- PART B
UPDATE student 
SET department_id = 2 
WHERE student_name = 'Arun Kumar';

UPDATE course 
SET course_fee = course_fee + 0.10*course_fee;

DELETE FROM student 
WHERE student_name = 'Amit Singh';

DELETE FROM department 
WHERE department_id = 3;

-- PART C
ALTER TABLE student 
ADD phone_number VARCHAR(15);

ALTER TABLE student 
MODIFY student_name VARCHAR(100);

ALTER TABLE department 
DROP COLUMN building;

-- PART D 
SELECT * 
FROM student 
WHERE age > 20 AND department_id = 1;

SELECT * 
FROM student 
WHERE email LIKE '%@gmail.com';

SELECT * 
FROM student 
ORDER BY admission_date DESC;

SELECT COUNT(*) AS total_students 
FROM student;

SELECT AVG(age) AS average_age 
FROM student;

SELECT department_id, COUNT(*) AS student_count 
FROM student 
GROUP BY department_id;

SELECT s.student_name, s.email, d.department_name 
FROM student s 
INNER JOIN department d ON s.department_id = d.department_id;