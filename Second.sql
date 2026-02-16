CREATE DATABASE HARDWORK;
USE HARDWORK;
CREATE TABLE Employee (
id INT PRIMARY KEY,
name VARCHAR(50),
salary INT  
);
INSERT INTO  Employee
(id,name,salary)
VALUES
(1,"karan",2000000),
(2,"arjun",2100000),
(3,"Shakti",3000000);
SElECT * FROM Employee;