CREATE DATABASE Emp;
USE Emp;
CREATE TABLE temp1 (
id INT UNIQUE
);

INSERT INTO  temp1 VALUES (1);
INSERT INTO temp1  VALUES (1);

SELECT * FROM temp1;

CREATE TABLE temp2 (
id INT ,
name VARCHAR(50),
 age INT,
 city VARCHAR(50),
 PRIMARY KEY (id,name)
);

USE Emp;
CREATE TABLE emp (
id INT ,
salary INT DEFAULT 25000);
INSERT INTO  emp (id) VALUES (101);
SELECT * FROM emp;

CREATE DATABASE school;
USE  school;

CREATE TABLE student3 (
rollno INT PRIMARY KEY,
name VARCHAR(50),
marks INT NOT NULL,
grade VARCHAR(1),
city VARCHAR(20)
);
INSERT INTO student3
(rollno, name, marks, grade, city)
VALUES
(101, "anil", 78, "C", "Pune"),
(102, "bhumika", 93, "A", "Mumbai"),
(103, "chetan", 85, "B", "Mumbai"),
(104, "dhruv", 96, "Α", "Delhi"),
(105, "emanuel", 12, "F", "Delhi"),
(106, "farah", 82, "B", "Delhi");

SELECT name, marks FROM student3;
SElECT * FROM student3 ;
SElECT DISTINCT city FROM student3;

