create database bankdb;
use bankdb;

CREATE TABLE Customers (
    customer_id INT ,
    customer_name VARCHAR(100),
    age INT,
    city VARCHAR(50),
    phone VARCHAR(15)
);
CREATE TABLE customer_account (
    account_id INT ,
    customer_id INT,
    account_type VARCHAR(30),
    balance DECIMAL(12,2),
    opening_date DATE
);
CREATE TABLE customer_Transaction (
    transaction_id INT ,
    account_id INT,
    transaction_type VARCHAR(20),
    amount DECIMAL(12,2),
    transaction_date DATE
);
INSERT INTO Customers VALUES
(101, 'Rahul Sharma', 28, 'Mumbai', '9876543210'),
(102, 'Priya Patil', 32, 'Pune', '9876543211'),
(103, 'Amit Verma', 25, 'Nashik', '9876543212'),
(104, 'Sneha Kulkarni', 35, 'Thane', '9876543213'),
(105, 'Karan Shah', 40, 'Mumbai', '9876543214');
INSERT INTO customer_account VALUES
(2001, 101, 'Savings', 50000.00, '2024-01-15'),
(2002, 102, 'Current', 125000.00, '2023-06-20'),
(2003, 103, 'Savings', 25000.00, '2024-08-10'),
(2004, 104, 'Salary', 75000.00, '2022-11-05'),
(2005, 105, 'Current', 150000.00, '2021-03-12');
INSERT INTO customer_Transaction VALUES
(301, 2001, 'Deposit', 10000.00, '2026-01-10'),
(302, 2002, 'Withdrawal', 5000.00, '2026-01-12'),
(303, 2003, 'Deposit', 15000.00, '2026-01-15'),
(304, 2004, 'Withdrawal', 8000.00, '2026-01-18'),
(305, 2005, 'Deposit', 20000.00, '2026-01-20');

select * from Customers;
select * from customer_account;
select * from customer_Transaction;

-- inner join
-- Example: Display customers who have bank accounts.
select c.customer_id, c.customer_name, c.city, a.account_id, a.account_type,a.balance from Customers c 
inner join customer_account a  on c.customer_id = a.customer_id;
-- left join
-- Display all customers, including customers who do not have an account.
select c.customer_id, c.customer_name, c.city, a.account_id, a.account_type, a.balance FROM Customers c
LEFT JOIN customer_account a ON c.customer_id = a.customer_id;
-- right join
select c.customer_id, c.customer_name, c.city, a.account_id, a.account_type, a.balance FROM Customers c
right JOIN customer_account a ON c.customer_id = a.customer_id;
-- self join
-- Find customers who belong to the same city.
SELECT A.customer_name AS Customer_1, B.customer_name AS Customer_2, A.city FROM Customers A
INNER JOIN Customers B ON A.city = B.city AND A.customer_id < B.customer_id;
-- full outer join
select c.customer_id, c.customer_name, c.city, a.account_id, a.account_type, a.balance FROM Customers c
LEFT JOIN customer_account a ON c.customer_id = a.customer_id union select c.customer_id, c.customer_name, c.city, a.account_id, a.account_type, a.balance FROM Customers c
right JOIN customer_account a ON c.customer_id = a.customer_id;
-- cross join
-- Display every possible combination of customers and bank accounts.
SELECT c.customer_name, a.account_id, a.account_type, a.balance FROM Customers c
CROSS JOIN customer_account a;

-- 2. Display customer names with all possible account types.
select c.customer_name, a.account_type from Customers c cross join customer_account a;
-- 3. Display all possible combinations of customers and transaction types.
select c.customer_name, t.transaction_type from Customers c cross join customer_Transaction t;
-- 4. Generate all possible combinations of customer names and account balances.
select c.customer_name, a.balance from Customers c cross join customer_account a;
-- 5. Use CROSS JOIN with WHERE to display only matching customer-account records.
select c.customer_name, c.customer_id, a.account_id, a.account_type, a.balance from Customers c cross join customer_account a where c.customer_id = a.customer_id;
