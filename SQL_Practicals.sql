-- SQL (DDL, DML, TCL, DQL, JOINS, FUNCTIONS) --

-- 1. CREATE DATABASE
CREATE DATABASE CollegeDB;

USE CollegeDB;

-- 2. DDL (DATA DEFINITION LANGUAGE)

-- CREATE TABLE
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50),
    marks INT
);

-- ALTER TABLE: ADD COLUMN
ALTER TABLE Student ADD email VARCHAR(100);

-- ALTER TABLE: MODIFY COLUMN (MySQL)
ALTER TABLE Student MODIFY name VARCHAR(100);

-- ALTER TABLE: RENAME COLUMN (MySQL 8+)
ALTER TABLE Student RENAME COLUMN city TO address;

-- ALTER TABLE: DROP COLUMN
ALTER TABLE Student DROP COLUMN email;

-- RENAME TABLE
RENAME TABLE Student TO Students;

-- TRUNCATE TABLE
TRUNCATE TABLE Students;

-- DROP TABLE
-- DROP TABLE Students;

-- 3. DML (DATA MANIPULATION LANGUAGE)

-- INSERT SINGLE RECORD
INSERT INTO Students
VALUES (1, 'Manas', 22, 'Pune', 85);

-- INSERT MULTIPLE RECORDS
INSERT INTO Students VALUES
(2, 'Rahul', 21, 'Mumbai', 78),
(3, 'Priya', 23, 'Pune', 92),
(4, 'Amit', 22, 'Nashik', 65),
(5, 'Sneha', 21, 'Mumbai', 88);

-- UPDATE RECORD
UPDATE Students
SET marks = 90
WHERE student_id = 1;

-- DELETE RECORD
DELETE FROM Students
WHERE student_id = 5;

-- 4. DQL (DATA QUERY LANGUAGE)

-- DISPLAY ALL RECORDS
SELECT * FROM Students;

-- DISPLAY SPECIFIC COLUMNS
SELECT name, marks FROM Students;

-- DISTINCT
SELECT DISTINCT address FROM Students;

-- WHERE
SELECT * FROM Students
WHERE marks > 75;

-- AND
SELECT * FROM Students
WHERE marks > 70 AND age > 21;

-- OR
SELECT * FROM Students
WHERE address = 'Pune' OR address = 'Mumbai';

-- NOT
SELECT * FROM Students
WHERE NOT address = 'Pune';

-- BETWEEN
SELECT * FROM Students
WHERE marks BETWEEN 70 AND 90;

-- IN
SELECT * FROM Students
WHERE address IN ('Pune', 'Mumbai');

-- LIKE
SELECT * FROM Students
WHERE name LIKE 'M%';

-- STARTS WITH
SELECT * FROM Students
WHERE name LIKE 'A%';

-- ENDS WITH
SELECT * FROM Students
WHERE name LIKE '%a';

-- CONTAINS
SELECT * FROM Students
WHERE name LIKE '%an%';

-- IS NULL
SELECT * FROM Students
WHERE address IS NULL;

-- 5. ORDER BY (SORTING)

-- ASCENDING ORDER
SELECT * FROM Students
ORDER BY marks ASC;

-- DESCENDING ORDER
SELECT * FROM Students
ORDER BY marks DESC;

-- SORT BY NAME
SELECT * FROM Students
ORDER BY name ASC;

-- 6. LIMIT

-- FIRST 3 RECORDS
SELECT * FROM Students
LIMIT 3;

-- SKIP FIRST 2 AND DISPLAY NEXT 2
SELECT * FROM Students
LIMIT 2 OFFSET 2;

-- 7. AGGREGATE FUNCTIONS

-- COUNT
SELECT COUNT(*) FROM Students;

-- SUM
SELECT SUM(marks) FROM Students;

-- AVG
SELECT AVG(marks) FROM Students;

-- MAX
SELECT MAX(marks) FROM Students;

-- MIN
SELECT MIN(marks) FROM Students;

-- 8. STRING FUNCTIONS

-- UPPERCASE
SELECT UPPER(name) FROM Students;

-- LOWERCASE
SELECT LOWER(name) FROM Students;

-- LENGTH
SELECT LENGTH(name) FROM Students;

-- CONCAT
SELECT CONCAT(name, ' - ', address) FROM Students;

-- SUBSTRING
SELECT SUBSTRING(name, 1, 3) FROM Students;

-- TRIM
SELECT TRIM(name) FROM Students;

-- 9. NUMERIC FUNCTIONS

-- ROUND
SELECT ROUND(85.678, 2);

-- CEIL
SELECT CEIL(85.2);

-- FLOOR
SELECT FLOOR(85.9);

-- ABSOLUTE VALUE
SELECT ABS(-25);

-- 10. DATE FUNCTIONS

-- CURRENT DATE
SELECT CURDATE();

-- CURRENT TIME
SELECT CURTIME();

-- CURRENT DATE AND TIME
SELECT NOW();

-- YEAR
SELECT YEAR(NOW());

-- MONTH
SELECT MONTH(NOW());

-- DAY
SELECT DAY(NOW());

-- 11. GROUP BY

-- COUNT STUDENTS IN EACH CITY
SELECT address, COUNT(*)
FROM Students
GROUP BY address;

-- AVERAGE MARKS IN EACH CITY
SELECT address, AVG(marks)
FROM Students
GROUP BY address;

-- 12. HAVING

-- CITIES HAVING MORE THAN 1 STUDENT
SELECT address, COUNT(*)
FROM Students
GROUP BY address
HAVING COUNT(*) > 1;

-- CITIES HAVING AVERAGE MARKS ABOVE 75
SELECT address, AVG(marks)
FROM Students
GROUP BY address
HAVING AVG(marks) > 75;

-- 13. JOINS

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary INT,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

INSERT INTO Department VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance');

INSERT INTO Employee VALUES
(101, 'Rahul', 40000, 1),
(102, 'Priya', 50000, 2),
(103, 'Amit', 35000, 1),
(104, 'Sneha', 45000, 3);

-- INNER JOIN
SELECT Employee.emp_name, Department.dept_name
FROM Employee
INNER JOIN Department
ON Employee.dept_id = Department.dept_id;

-- LEFT JOIN
SELECT Employee.emp_name, Department.dept_name
FROM Employee
LEFT JOIN Department
ON Employee.dept_id = Department.dept_id;

-- RIGHT JOIN
SELECT Employee.emp_name, Department.dept_name
FROM Employee
RIGHT JOIN Department
ON Employee.dept_id = Department.dept_id;

-- CROSS JOIN
SELECT Employee.emp_name, Department.dept_name
FROM Employee
CROSS JOIN Department;

-- 14. SUBQUERIES

-- EMPLOYEE WITH HIGHEST SALARY
SELECT * FROM Employee
WHERE salary = (SELECT MAX(salary) FROM Employee);

-- EMPLOYEES EARNING ABOVE AVERAGE SALARY
SELECT * FROM Employee
WHERE salary > (SELECT AVG(salary) FROM Employee);


-- 15. VIEWS

CREATE VIEW StudentView AS
SELECT name, marks
FROM Students;

-- DISPLAY VIEW
SELECT * FROM StudentView;

-- DROP VIEW
DROP VIEW StudentView;

-- 16. INDEX

CREATE INDEX idx_student_name
ON Students(name);

-- DISPLAY INDEXES
SHOW INDEX FROM Students;

-- DROP INDEX
DROP INDEX idx_student_name ON Students;

-- 17. TCL (TRANSACTION CONTROL LANGUAGE)

START TRANSACTION;

UPDATE Students
SET marks = 95
WHERE student_id = 1;

-- SAVEPOINT
SAVEPOINT sp1;

UPDATE Students
SET marks = 80
WHERE student_id = 2;

-- ROLLBACK TO SAVEPOINT
ROLLBACK TO sp1;

-- COMMIT
COMMIT;

-- FULL ROLLBACK EXAMPLE
START TRANSACTION;

DELETE FROM Students
WHERE student_id = 3;

ROLLBACK;

-- 18. CONSTRAINTS

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    fees INT CHECK (fees > 0),
    course_code VARCHAR(20) UNIQUE,
    dept_id INT DEFAULT 1
);

-- FOREIGN KEY EXAMPLE
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

-- 19. SEQUENCE (MySQL ALTERNATIVE)

-- AUTO_INCREMENT
CREATE TABLE SequenceDemo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO SequenceDemo(name)
VALUES ('Rahul'), ('Priya');

SELECT * FROM SequenceDemo;

-- 20. SYNONYM
-- MySQL DOES NOT SUPPORT CREATE SYNONYM.
-- USE VIEW AS AN ALTERNATIVE.

CREATE VIEW StudentAlias AS
SELECT * FROM Students;

