create database company_db;
use company_db;

create table employees(
	emp_id INT ,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    age INT,
    salary DECIMAL(10,2),
    experience INT,
    city VARCHAR(50),
    bonus DECIMAL(10,2)
);

INSERT INTO employees VALUES
(1, 'Amit', 'IT', 24, 35000, 2, 'Mumbai', 5000),
(2, 'Priya', 'HR', 28, 45000, 5, 'Pune', 7000),
(3, 'Rahul', 'IT', 30, 60000, 7, 'Mumbai', 10000),
(4, 'Sneha', 'Finance', 26, 40000, 3, 'Nashik', 6000),
(5, 'Karan', 'IT', 32, 75000, 9, 'Pune', 12000),
(6, 'Neha', 'HR', 23, 30000, 1, 'Mumbai', 4000),
(7, 'Vikas', 'Finance', 35, 85000, 12, 'Pune', 15000),
(8, 'Pooja', 'IT', 27, 50000, 4, 'Nashik', 8000);

select * from employees;

-- Arthmetic Operator
-- 1. Calculate the total salary and bonus for each employee (Addition).
select emp_name, salary, bonus, salary + bonus as total_income from employees;
-- 2. Calculate salary after deducting ₹2,000.
select emp_name, salary, salary - 2000 as remaining_amt from employees;
-- 3. Calculate annual salary from monthly salary.
select emp_name, salary, salary*12 as annual_sal from employees;
-- 4.Calculate monthly salary from annual salary.
SELECT emp_name, salary * 12 AS annual_salary, (salary * 12) / 12 AS monthly_salary
FROM employees;
-- Find the remainder when employee age is divided by 2.
select emp_name, age, age % 2 as remainder from employees;

-- Comparison Operators
-- 1. Find employees working in the IT department.
SELECT * FROM employees WHERE department = 'IT';
-- 2 Find employees who are not working in IT.
SELECT * FROM employees WHERE department != 'IT';
-- 3 Find employees earning more than ₹50,000.
SELECT emp_name, salary FROM employees WHERE salary > 50000;
-- 4 Find employees earning less than ₹50,000.
SELECT emp_name, salary FROM employees WHERE salary < 50000;
-- 5 Find employees having at least 5 years of experience.
SELECT emp_name, experience FROM employees WHERE experience >= 5;
-- 6 Subtraction assignment (-=) Decrease salary by ₹2,000.
UPDATE employees SET salary = salary - 2000 WHERE emp_id = 1;
-- 7 Multiplication assignment (*=) Double Amit's salary.
UPDATE employees SET salary = salary * 2 WHERE emp_id = 1;

-- Bitwise Operators
-- 1. Bitwise AND (&) Returns 1 when both corresponding bits are 1.
SELECT 5 & 3 AS result;
-- 2. Bitwise OR (|) Returns 1 when at least one corresponding bit is 1.
SELECT 5 | 3 AS result;
-- 3. Bitwise XOR (^) Returns 1 when the corresponding bits are different.
select 5 ^ 3 as result;
-- 4. Bitwise NOT (~) Reverses all bits.
SELECT ~5 AS result;
-- 5. perform a bitwise AND operation on employee IDs.
SELECT emp_name, emp_id, emp_id & 1 AS result FROM employees;

-- Logical Operators
-- 1. Find employees who work in IT AND earn more than ₹50,000.
select * from employees where department = 'IT' and salary > 50000;
-- 2. Find employees who work in IT OR HR.
SELECT * FROM employees WHERE department = 'IT' OR department = 'HR';
-- 3. Find employees who are NOT working in IT.
SELECT * FROM employees WHERE NOT department = 'IT';
-- 4. Find employees who satisfy exactly one of these conditions: - Salary greater than ₹50,000. - Experience greater than 5 years.
SELECT emp_name, salary, experience FROM employees WHERE salary > 50000 XOR experience > 5;
-- 5. Find employees whose salary is above ₹50,000 XOR whose city is Pune.
SELECT emp_name, salary, city FROM employees WHERE salary > 50000 XOR city = 'Pune';