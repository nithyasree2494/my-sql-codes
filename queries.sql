-- Students Table
CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50),
    marks INT
);

INSERT INTO students VALUES (1, 'Nithya', 23, 'Chennai', 95);
INSERT INTO students VALUES (2, 'Priya', 22, 'Madurai', 88);
INSERT INTO students VALUES (3, 'Divya', 23, 'Coimbatore', 92);
INSERT INTO students VALUES (4, 'Kavya', 21, 'Chennai', 76);

-- Basic Queries
SELECT * FROM students;
SELECT name, marks FROM students WHERE marks > 90;
SELECT name FROM students WHERE city = 'Chennai';
SELECT COUNT(*) AS total_students FROM students;
SELECT AVG(marks) AS average_marks FROM students;
SELECT city, COUNT(*) FROM students GROUP BY city;
SELECT * FROM students ORDER BY marks DESC;
SELECT * FROM students WHERE age >= 22 AND marks > 80;

-- Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    total_spent INT
);

INSERT INTO customers VALUES (101, 'Nithya', 'Chennai', 5000);
INSERT INTO customers VALUES (102, 'Priya', 'Madurai', 3000);
INSERT INTO customers VALUES (103, 'Divya', 'Chennai', 8000);

-- Join Query
SELECT s.name, c.total_spent
FROM students s
JOIN customers c ON s.name = c.customer_name;

SELECT city, SUM(total_spent) AS total_sales
FROM customers
GROUP BY city
ORDER BY total_sales DESC;

-- More Queries
SELECT * FROM students WHERE city = 'Chennai' AND marks > 85;
SELECT city, AVG(marks) AS avg_marks FROM students GROUP BY city;
SELECT name FROM students ORDER BY marks DESC LIMIT 3;
SELECT * FROM students WHERE name LIKE 'N%';
UPDATE students SET marks = 98 WHERE name = 'Nithya';
DELETE FROM students WHERE marks < 50;
