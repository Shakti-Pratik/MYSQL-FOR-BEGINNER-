CREATE DATABASE shakti;
USE shakti;

CREATE TABLE RGOVT(
rollno INT PRIMARY KEY,
name VARCHAR(50),
marks INT NOT NULL,
grade VARCHAR(1),
city VARCHAR(20)
);
INSERT INTO RGOVT
(rollno, name, marks, grade, city)
VALUES
(101, "anil", 78, "C", "Pune"),
(102, "bhumika", 93, "A", "Mumbai"),
(103, "chetan", 85, "B", "Mumbai"),
(104, "dhruv", 96, "Α", "Delhi"),
(105, "emanuel", 12, "F", "Delhi"),
(106, "farah", 82, "B", "Delhi");

SELECT * FROM RGOVT;

SELECT Avg(marks)
FROM RGOVT;

SELECT name, marks
FROM RGOVT
WHERE marks > 74.3333;

SELECT name, marks
FROM RGOVT
WHERE marks > (SELECT Avg(marks) FROM RGOVT);

SELECT rollno
FROM RGOVT
WHERE rollno % 2 = 0;

SELECT name, rollno
FROM RGOVT
WHERE rollno IN (102, 104, 106);

SELECT name, rollno
FROM RGOVT
WHERE rollno IN (
    SELECT rollno
    FROM RGOVT
    WHERE rollno % 2 = 0);

SELECT MAX(marks)
FROM (SELECT * FROM  RGOVT WHERE city = "Mumbai") AS temp;

CREATE VIEW view1 AS
SELECT rollno, name, marks FROM RGOVT;

DROP VIEW view1;

SELECT * FROM view1;
