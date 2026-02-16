CREATE DATABASE temp1;
DROP DATABASE temp1;
create database temp2;
DROP DATABASE temp2;
create database temp2;
DROP DATABASE IF EXISTS temp2;

CREATE DATABASE college;
CREATE DATABASE IF NOT EXISTS college;

USE college;
CREATE TABLE student (
id INT PRIMARY KEY,
name VARCHAR(50),
age INT NOT NULL 
);
INSERT INTO student VALUES (1, "AMAN" ,26);
INSERT INTO student VALUES (2, "Shakti" ,24);
SElECT * FROM student ;
SHOW DATABASES;
SHOW tables;
DROP TABLE student;

CREATE TABLE student (
rollno INT PRIMARY KEY,
name VARCHAR(50)
);
SElECT * FROM student ;
INSERT INTO student
(rollno,name )
VALUES
(101,"karan"),
(102,"arjun"),
(103,"Shakti");
SElECT * FROM student ;
INSERT INTO student VALUES (152, "Shakti");
