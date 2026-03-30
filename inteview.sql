-- Create database
CREATE DATABASE interview;
USE interview;

-- Create employees table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

-- Create projects table
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    emp_id INT,
    project_name VARCHAR(50),
    hours_worked INT
);

-- Insert employees
INSERT INTO employees VALUES
(1, 'Amit', 'IT', 60000),
(2, 'Ravi', 'HR', 40000),
(3, 'Neha', 'IT', 70000),
(4, 'Pooja', 'Finance', 50000),
(5, 'Kiran', 'IT', 55000),
(6, 'Arjun', 'HR', 45000); 

-- Insert projects
INSERT INTO projects VALUES
(101, 1, 'Website', 120),
(102, 1, 'App', 80),
(103, 2, 'Recruitment', 60),
(104, 3, 'Cloud', 150),
(105, 3, 'Security', 100),
(106, 4, 'Audit', 90),
(107, 5, 'Testing', 40);

------------------------------------------------------------

-- 1️⃣ Show each employee and total number of projects (including 0 projects)
SELECT e.name, COUNT(p.project_id) AS project_count
FROM employees e
LEFT JOIN projects p ON e.emp_id = p.emp_id
GROUP BY e.emp_id, e.name;

------------------------------------------------------------

-- 2️⃣ Show each employee and total projects (only employees with projects)
SELECT e.name, COUNT(p.project_id) AS project_count
FROM employees e
JOIN projects p ON e.emp_id = p.emp_id
GROUP BY e.emp_id, e.name;

------------------------------------------------------------

-- 3️⃣ Show employees who worked on at least one project
SELECT e.name, COUNT(p.project_id) AS project_count
FROM employees e
LEFT JOIN projects p ON e.emp_id = p.emp_id
GROUP BY e.emp_id, e.name
HAVING COUNT(p.project_id) > 0;

------------------------------------------------------------

-- 4️⃣ Show employees who worked on exactly one project
SELECT e.name, COUNT(p.project_id) AS project_count
FROM employees e
LEFT JOIN projects p ON e.emp_id = p.emp_id
GROUP BY e.emp_id, e.name
HAVING COUNT(p.project_id) = 1;

------------------------------------------------------------

-- 5️⃣ Show employees whose ALL projects have hours > 50
SELECT e.name
FROM employees e
JOIN projects p ON e.emp_id = p.emp_id
GROUP BY e.emp_id, e.name
HAVING MIN(p.hours_worked) > 50;

------------------------------------------------------------

-- 6️⃣ Show employees who worked on at least one project with hours > 100
SELECT DISTINCT e.name
FROM employees e
JOIN projects p ON e.emp_id = p.emp_id
WHERE p.hours_worked > 100;

------------------------------------------------------------

-- 7️⃣ Show employees who worked on NO project with hours > 100
SELECT e.name
FROM employees e
JOIN projects p ON e.emp_id = p.emp_id
GROUP BY e.emp_id, e.name
HAVING MAX(p.hours_worked) <= 100;

------------------------------------------------------------