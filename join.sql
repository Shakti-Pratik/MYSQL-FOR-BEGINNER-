CREATE DATABASE shakti;
USE shakti;

CREATE TABLE moschool(
id INT PRIMARY KEY,
name VARCHAR(50)
);

INSERT INTO moschool(id, name)
VALUES
(101, "adam"),
(102, "bob"),
(103, "casey");

CREATE TABLE moschool1(
id INT PRIMARY KEY,
course VARCHAR(50)
);

INSERT INTO moschool1(id, course)
VALUES
(102, "english"),
(105, "math"),
(103, "science"),
(107, "computer science");

SELECT *
FROM moschool
INNER JOIN moschool1
ON moschool.id = moschool1.id;

SELECT *
FROM moschool
LEFT JOIN moschool1
ON moschool.id = moschool1.id;

SELECT *
FROM moschool
RIGHT JOIN moschool1
ON moschool.id = moschool1.id;

SELECT *
FROM moschool
LEFT JOIN moschool1
ON moschool.id = moschool1.id
UNION
SELECT *
FROM moschool
RIGHT JOIN moschool1
ON moschool.id = moschool1.id;

SELECT *
FROM moschool
LEFT JOIN moschool1
ON moschool.id = moschool1.id
WHERE moschool1.id IS NULL;

SELECT *
FROM moschool
RIGHT JOIN moschool1
ON moschool.id = moschool1.id
WHERE moschool.id  IS NULL;

CREATE TABLE employee101 (
id INT PRIMARY KEY,
name VARCHAR(50),
manager_id INT
);


INSERT INTO employee101 (id, name, manager_id)
VALUES
(101, "adam", 103),
(102, "bob", 104),
(103, "casey", NULL),
(104, "donald", 103);

SELECT * FROM employee101;

SELECT * 
FROM employee101 as a
JOIN employee101 as b
ON a.id = b.manager_id;

SELECT a.name as manager_name,b.name
FROM employee101 as a
JOIN employee101 as b
ON a.id = b.manager_id;

SELECT name FROM employee101
UNION 
SELECT name FROM employee101;

SELECT name FROM employee101
UNION ALL
SELECT name FROM employee101;

