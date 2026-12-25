CREATE database order_by_ex;
USE order_by_ex;
CREATE table SuperStore(
order_id varchar(20),
order_date date,
customer_name varchar(100),
city VARCHAR(50),
state VARCHAR(50),
category VARCHAR(50),
sub_category VARCHAR(50),
product_name VARCHAR(100),
sales DECIMAL(10,2),
quantity INT,
discount DECIMAL(5,2),
profit DECIMAL(10,2),
payment_mode VARCHAR(30),
region VARCHAR(30)
);

select * from SuperStore;
INSERT INTO SuperStore VALUES
('ORD101','2026-01-05','Rahul Sharma','Pune','Maharashtra','Technology','Phones','iPhone 15',75000,2,0.10,12000,'UPI','West'),

('ORD102','2026-01-08','Priya Patil','Mumbai','Maharashtra','Furniture','Chairs','Office Chair',8500,3,0.05,1800,'Card','West'),

('ORD103','2026-01-10','Amit Verma','Delhi','Delhi','Office Supplies','Paper','A4 Paper',1200,10,0.00,300,'Cash','North'),

('ORD104','2026-01-12','Sneha Desai','Kolhapur','Maharashtra','Technology','Laptops','HP Laptop',55000,1,0.15,5000,'UPI','West'),

('ORD105','2026-01-15','Vikas Shah','Ahmedabad','Gujarat','Furniture','Tables','Wooden Table',18000,2,0.20,2500,'Card','West'),

('ORD106','2026-01-18','Neha Joshi','Bengaluru','Karnataka','Technology','Phones','Samsung Phone',32000,2,0.10,4500,'UPI','South'),

('ORD107','2026-01-20','Karan Mehta','Jaipur','Rajasthan','Office Supplies','Binders','Ring Binder',500,5,0.00,150,'Cash','North'),

('ORD108','2026-01-22','Pooja Kulkarni','Nashik','Maharashtra','Furniture','Chairs','Gaming Chair',12000,1,0.25,-500,'Card','West'),

('ORD109','2026-01-25','Rohit Kumar','Chennai','Tamil Nadu','Technology','Laptops','Dell Laptop',65000,2,0.05,9000,'UPI','South'),

('ORD110','2026-01-28','Anjali Rao','Hyderabad','Telangana','Office Supplies','Storage','File Cabinet',7500,3,0.10,1100,'Cash','South');

-- ORDER BY ASC – Ascending Order
-- Sort sales from lowest to highest.
SELECT * FROM SuperStore ORDER BY sales ASC;

-- ORDER BY DESC – Descending Order
-- Sort sales from highest to lowest.
SELECT * FROM SuperStore ORDER BY sales DESC;

-- ORDER BY on Text Columns
-- Sort customer names alphabetically.
SELECT customer_name, city, sales FROM SuperStore ORDER BY customer_Name ASC;

-- Sort cities in reverse alphabetical order.
SELECT customer_name, City FROM SuperStore ORDER BY city DESC;

-- ORDER BY on Multiple Columns
-- You can sort using more than one column.
-- Example: Sort by Region ascending and Sales descending.
SELECT * FROM SuperStore ORDER BY region ASC, sales DESC;

-- ORDER BY with WHERE
-- Find orders from Maharashtra and sort them by Sales from highest to lowest.
SELECT * FROM SuperStore WHERE state = 'Maharashtra' ORDER BY sales DESC;

-- Display all orders sorted by Sales in ascending order.
select * from SuperStore order by sales ASC;

-- Display all orders sorted by Profit in descending order.
select * from SuperStore order by profit DESC;

-- Display customer names alphabetically.
select customer_name from SuperStore  order by customer_name ASC;

-- Display cities in descending alphabetical order.
select city from SuperStore order by city DESC;

-- Sort orders by Quantity from highest to lowest.
select * from SuperStore order by quantity DESC;

-- Display Maharashtra orders sorted by Sales descending.
select * from SuperStore where state = 'Maharashtra' order by sales DESC;