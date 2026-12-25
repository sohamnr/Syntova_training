CREATE database Where_Clause_RealTimeExample;
USE Where_Clause_RealTimeExample;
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

-- 1 find orders from MH
select * from SuperStore where state = 'Maharashtra';

-- 2 find sales greater than 30000
select * from SuperStore where sales > 30000;

-- 3 find sales less than 10000
select * from SuperStore where sales < 10000;

-- 4 find orders with quantity >=2
select * from SuperStore  where quantity >=2;

-- 5 find orders with discount <= 10%
select * from SuperStore where discount <= 0.10;

-- 6 exclude cash payments
select * from SuperStore where payment_mode <> 'cash';  

-- 7 Find all orders where sales are greater than 20000.
select * from SuperStore where sales > 20000;

-- 8 Find customers from Maharashtra.
select customer_name from SuperStore where state = 'Maharashtra';

-- 9 Find orders where profit is less than 1000.
select * from SuperStore where profit < 1000;

-- 10 Find orders where quantity is greater than or equal to 3.
select * from SuperStore where quantity >= 3;
-- 11 Find orders where discount is not equal to 0.
select * from SuperStore where discount <> 0; 
