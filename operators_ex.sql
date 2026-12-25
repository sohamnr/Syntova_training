CREATE database operator_ex;
USE operator_ex;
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
select * from SuperStore;

-- PART A 
--  Find Maharashtra orders where Sales > 30,000 AND Quantity > 1.
select * from SuperStore where state = 'Maharashtra' and sales > 30000 and quantity > 1;

-- Find orders from Pune OR Mumbai OR Nashik
select * from SuperStore where city = 'Pune' or city = 'Mumbai' or city = ' Nashik';

-- Find orders where Category is not Technology.
select * from SuperStore where not category = 'Technology';

-- Find orders where Payment_Mode is not Cash AND Profit > 1,000.
select * from SuperStore where not payment_mode = 'Cash' and profit > 1000;

--  Find orders from Maharashtra OR Karnataka with Sales > 20,000.
select * from SuperStore where state = 'Maharashtra' or state = 'Karnataka' and sales > 20000;

-- Find orders where Sales are between 10,000 and 50,000 AND Discount is below 0.15.
select * from SuperStore where sales between 10000 and 50000 and discount < 0.15;

-- Find orders that are NOT from West region OR have Profit below 1,000.
select * from SuperStore where not region = 'West' or profit < 1000;

-- Find Furniture orders where Sales > 10,000 AND Profit > 0.
select * from SuperStore where category = 'Furniture' and sales > 10000 and profit > 0;

-- PART B UPDATE
-- Update ORD103 city to Kolhapur.
update SuperStore set city = 'Kolhapur' where order_id = 'ORD103';

-- Change ORD105 payment mode to UPI.
update SuperStore set payment_mode = 'UPI' where order_id = 'ORD105';

-- Update ORD106 Sales to 35,000 and Profit to 5,500.
update SuperStore set sales = 35000 and profit = 5500 where order_id = 'ORD106';

-- Increase the discount of all Furniture orders to 0.20.
update SuperStore set discount = 0.20 where category = 'Furniture';

--  Change payment mode to Card for orders from South region with Sales > 30,000
update SuperStore set payment_mode = 'Card' where region = 'South' and sales > 30000;

-- Update the Sub_Category of ORD110 to Storage Solutions.
update SuperStore set sub_category = 'Storage_Solutions' where order_id = 'ORD110';

-- PART C DELETE
-- Delete ORD107.
delete from SuperStore where order_id = 'ORD107';

-- Delete orders where Quantity = 1 AND Payment_Mode = cash
delete from SuperStore where quantity = 1 and payment_mode = 'Cash';

--  Delete orders from North region with Sales below 1,000.
delete from SuperStore where region = 'North' and sales < 1000;


