/*
--------------------------------------------------
Course       : MySQL Practical
Session      : 13A - Extended DDL Assignment
Topic        : DROP TABLE
Purpose      : Removing Existing Tables
Author       : Diyon Saju
Date         : 13-12-2026
--------------------------------------------------
*/
USE college_db;
#Q16

CREATE TABLE temp_test
(
    id INT PRIMARY KEY,
    note VARCHAR(50)
);
INSERT INTO temp_test
(id, note)
VALUES
(1, 'Sample Record');
SELECT * FROM temp_test;
DROP TABLE temp_test;
SHOW TABLES;
#Q17

DROP TABLE IF EXISTS department_copy;
SHOW TABLES;
-- IF EXISTS prevents an error if the table
-- does not exist when the script is executed again.
#Q18

DROP TABLE department;
SHOW CREATE TABLE student;
ALTER TABLE student
DROP FOREIGN KEY student_ibfk_1;
DROP TABLE department;