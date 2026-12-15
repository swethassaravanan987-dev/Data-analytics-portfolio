-- Employee Management & Salary Analysis
-- Database: MySQL
-- Project: Data Analytics Portfolio

CREATE DATABASE IF NOT EXISTS employee_management_final;
USE employee_management_final;

-- 1. Create departments table
CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL,
    location VARCHAR(50)
);

-- 2. Insert department records
INSERT INTO departments (department_id, department_name, location)
VALUES
    (1, 'IT', 'Chennai'),
    (2, 'HR', 'Bangalore'),
    (3, 'Sales', 'Mumbai'),
    (4, 'Finance', 'Hyderabad');

-- 3. Create employees table
CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    age INT,
    salary DECIMAL(10,2),
    city VARCHAR(50),
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

-- 4. Insert 10 employee records
INSERT INTO employees
    (employee_id, employee_name, department_id, age, salary, city)
VALUES
    (1, 'Arun',    1, 24, 35000, 'Chennai'),
    (2, 'Priya',   2, 25, 30000, 'Bangalore'),
    (3, 'Karthik', 1, 27, 45000, 'Chennai'),
    (4, 'Divya',   4, 26, 38000, 'Coimbatore'),
    (5, 'Rahul',   3, 28, 32000, 'Madurai'),
    (6, 'Sneha',   2, 23, 28000, 'Chennai'),
    (7, 'Vijay',   1, 29, 50000, 'Bangalore'),
    (8, 'Meena',   4, 27, 42000, 'Madurai'),
    (9, 'Ajay',    3, 25, 31000, 'Coimbatore'),
    (10, 'Nisha',  1, 26, 40000, 'Chennai');

-- 5. View all employee records
SELECT * FROM employees;

-- 6. View all department records
SELECT * FROM departments;

-- 7. Count employees in each department
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_employees DESC;

-- 8. Calculate average salary by department
SELECT
    d.department_name,
    AVG(e.salary) AS average_salary
FROM departments d
INNER JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY average_salary DESC;

-- 9. Find highest and lowest salary
SELECT
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees;

-- 10. Find the highest-paid employee
SELECT
    employee_name,
    salary,
    city
FROM employees
ORDER BY salary DESC
LIMIT 1;

-- 11. Find the lowest-paid employee
SELECT
    employee_name,
    salary,
    city
FROM employees
ORDER BY salary ASC
LIMIT 1;

-- 12. Find employees earning more than the overall average salary
SELECT
    employee_name,
    salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
)
ORDER BY salary DESC;

-- 13. Count employees by city
SELECT
    city,
    COUNT(*) AS total_employees
FROM employees
GROUP BY city
ORDER BY total_employees DESC;

-- 14. Calculate total salary by department
SELECT
    d.department_name,
    SUM(e.salary) AS total_salary
FROM departments d
INNER JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_salary DESC;

-- 15. Overall salary summary
SELECT
    COUNT(*) AS total_employees,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary,
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees;

-- 16. Update an employee salary (example)
UPDATE employees
SET salary = 38000
WHERE employee_id = 1;

-- Verify the updated employee record
SELECT
    employee_id,
    employee_name,
    salary
FROM employees
WHERE employee_id = 1;

-- 17. Categorize employees based on salary
SELECT
    employee_name,
    salary,
    CASE
        WHEN salary >= 50000 THEN 'High Salary'
        WHEN salary >= 30000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS salary_category
FROM employees
ORDER BY salary DESC;

-- 18. Department-wise salary summary with HAVING
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees,
    AVG(e.salary) AS average_salary,
    MAX(e.salary) AS highest_salary,
    MIN(e.salary) AS lowest_salary
FROM departments d
INNER JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING AVG(e.salary) > 30000
ORDER BY average_salary DESC;

-- 19. Employee details with department name (INNER JOIN)
SELECT
    e.employee_id,
    e.employee_name,
    d.department_name,
    e.salary,
    e.city
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
ORDER BY e.employee_id;

-- 20. All departments, including departments with no employees (LEFT JOIN)
SELECT
    d.department_name,
    e.employee_name
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
ORDER BY d.department_name, e.employee_name;
USE employee_management_final;

SELECT * FROM employees;
SELECT * FROM departments;