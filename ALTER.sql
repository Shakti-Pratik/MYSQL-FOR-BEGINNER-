CREATE DATABASE ABCD ;
USE ABCD;

CREATE TABLE  Jagatsinghpur(
rollno INT PRIMARY KEY,
name VARCHAR(50),
marks INT NOT NULL,
grade VARCHAR(1),
city VARCHAR(20)
);
INSERT INTO Jagatsinghpur
(rollno, name, marks, grade, city)
VALUES
(101, "anil", 78, "C", "Pune"),
(102, "bhumika", 93, "A", "Mumbai"),
(103, "chetan", 85, "B", "Mumbai"),
(104, "dhruv", 96, "Α", "Delhi"),
(105, "emanuel", 12, "F", "Delhi"),
(106, "farah", 82, "B", "Delhi");

SELECT * FROM Jagatsinghpur;

ALTER TABLE  Jagatsinghpur
ADD COLUMN age INT NOT NULL DEFAULT 19;

ALTER TABLE Jagatsinghpur
MODIFY COLUMN age VARCHAR(2);

ALTER TABLE Jagatsinghpur
CHANGE age stu_age INT;

INSERT INTO Jagatsinghpur
(rollno, name, marks, stu_age)
VALUES
(107, "gargi", 68, 100);

ALTER TABLE Jagatsinghpur
DROP COLUMN stu_age ;

ALTER TABLE JAGA
RENAME TO Jagatsinghpur

