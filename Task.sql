CREATE DATABASE ABCD ;
USE ABCD;

CREATE TABLE  Task(
rollno INT PRIMARY KEY,
name VARCHAR(50),
marks INT NOT NULL,
grade VARCHAR(1),
city VARCHAR(20)
);
INSERT INTO Task
(rollno, FULL_name, marks, grade, city)
VALUES
(101, "anil", 78, "C", "Pune"),
(102, "bhumika", 93, "A", "Mumbai"),
(103, "chetan", 85, "B", "Mumbai"),
(104, "dhruv", 96, "Α", "Delhi"),
(105, "emanuel", 12, "F", "Delhi"),
(106, "farah", 82, "B", "Delhi");

SELECT * FROM Task;

ALTER TABLE Task
CHANGE name FULL_name VARCHAR(50);

SET SQL_SAFE_UPDATES=0;

DELETE FROM  Task 
WHERE marks < 80;

ALTER TABLE  Task 
DROP COLUMN grade ;

TRUNCATE TABLE Task;