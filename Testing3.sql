CREATE DATABASE clause;
USE  clause;

CREATE TABLE testing (
rollno INT PRIMARY KEY,
name VARCHAR(50),
marks INT NOT NULL,
grade VARCHAR(1),
city VARCHAR(20)
);
INSERT INTO testing
(rollno, name, marks, grade, city)
VALUES
(101, "anil", 78, "C", "Pune"),
(102, "bhumika", 93, "A", "Mumbai"),
(103, "chetan", 85, "B", "Mumbai"),
(104, "dhruv", 96, "Α", "Delhi"),
(105, "emanuel", 12, "F", "Delhi"),
(106, "farah", 82, "B", "Delhi");

SELECT * FROM testing WHERE marks > 80;
SELECT * FROM testing WHERE city = "Mumbai";
SELECT * FROM testing WHERE marks+10 > 100;
SELECT * FROM testing WHERE marks > 80 AND city = "Mumbai";
SELECT * FROM testing WHERE marks > 90 OR city = "Mumbai";
SELECT * FROM testing WHERE marks BETWEEN 80 AND 90;
SELECT * FROM testing WHERE city IN ("Delhi", "Mumbai");
SELECT * FROM testing WHERE city NOT IN ("Delhi", "Mumbai");
SELECT * FROM testing WHERE marks > 70 LIMIT 3 ;
SELECT * FROM testing ORDER BY city ASC;
SELECT * FROM testing ORDER BY marks ASC;
SELECT * FROM testing ORDER BY marks DESC LIMIT 3 ;
SELECT max(marks) FROM testing;
SELECT avg(marks) FROM testing;
SELECT COUNT(name) FROM testing;
SELECT min(marks) FROM testing;
SELECT sum(marks) FROM testing;
SELECT city, count(name) FROM testing GROUP BY city;
SELECT city,name, count(name) FROM testing GROUP BY city,name;
SELECT city, avg(marks) FROM testing GROUP BY city;
SELECT city, avg(marks) FROM testing GROUP BY city ORDER BY avg(marks) DESC;
SELECT count(name), city FROM testing GROUP BY city HAVING max(marks) > 90;
SELECT city FROM testing  WHERE grade = "A" GROUP BY city HAVING max(marks) >= 93 ORDER BY city DESC;
SET SQL_SAFE_UPDATES=0;
UPDATE testing SET grade = "O" WHERE grade = "A";
SElECT * FROM testing;
UPDATE testing SET grade = "O" WHERE rollno = 104;
UPDATE testing SET marks = 92 WHERE rollno = 105;
UPDATE testing SET marks = marks + 1; 
UPDATE testing SET marks = 12 WHERE rollno = 105;
DELETE FROM testing WHERE marks < 33;









