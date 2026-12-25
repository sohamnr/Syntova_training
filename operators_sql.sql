CREATE database operators;
use operators;
CREATE table superstore(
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
select * from superstore;

-- AND operator
-- 1 find orders from MH with sales greater than 20000
select * from superstore where state = 'Maharashtra' and sales > 20000;

-- 2 find orders with quantity greater than 1 and profit greater than 2000
select * from superstore where quantity > 1 and profit > 2000;

-- 3 find tech orders with upi payments
select * from superstore where category = 'Technology' and payment_mode = 'UPI';

-- OR operator
-- 1 find orders from pune or mumbai
select * from superstore where city = 'Pune' or city = 'Mumbai';

-- 2 find orders from tech or furniture
select * from superstore where category = 'Technology' or category = 'Furniture';

-- 3 find orders paid through cash or card
select * from superstore where payment_mode = 'Cash' or payment_mode = 'Card';

-- NOT operator
-- 1 find all orders except MH
select * from superstore where not state = 'Maharashtra';

-- 2 find orders that are not paid via upi
select * from superstore where not payment_mode = 'UPI';

-- 3 find orders that do not belong to tech
select * from superstore where not category = 'Technology';

-- Combining AND, OR, NOT 
-- 1 find tech orders from MH or KA 
select * from superstore where category = 'Technology' and ( state = 'Maharashtra' or state = 'Karnataka');

-- 2 find orders where sales exceed 20000 and payment is not cash 
select * from superstore where sales > 20000 and not payment_mode = 'cash';

-- 3 find orders from pune or mumbai with profit greater than 1000
select * from superstore where (city = 'Pune' or city = 'Mumbai') and profit > 1000;

-- UPDATE statement
-- 1 update customer's city 
update superstore set city = 'Satara' where order_id = 'ORD102';

-- 2 update payment mode 
update superstore set payment_mode = 'UPI' where order_id = 'ORD102'; 

-- 3 update multiple columns 
update superstore set sales = 60000, profit = 8000 where order_id = 'ORD104';

-- 4 increase discount for furniture orders
update superstore set discount = 0.15 where category = 'Furniture';

-- 5 update records using multiple conditions
update superstore set payment_mode = 'Card' where city = 'Pune' and sales > 50000;

-- DELETE statement
-- 1 delete one order 
delete from superstore where order_id = 'ORD107';

-- 2 delete orders from a particular city
delete from superstore where city = 'Jaipur';

-- 3 delele orders with 0 proofit
delete from superstore where profit = 0;

-- 4 delete orders with negative profit
delete from superstore where profit < 0;

-- 5 delele orders  from particular payment mode
delete from superstore where payment_mode = 'Cash';

-- Limit Clause
-- 1 display first 5 records 
select * from superstore limit 5;

-- 2 dsiplay first 3 orders with highest sales
select * from superstore order by sales DESC limit 3;

-- 3 display 5 orders with lowest profit
select * from superstore order by profit ASC limit 5;

-- 4 limit with offset 
select * from superstore limit 5 offset 3;

-- 5 find top 3 profitable orders from MH 
select order_id, customer_name, state, sales, profit from superstore where state = 'Maharashtra' order by  profit DESC limit 3;

-- combine real-world sql queries
-- 1 find top 5 tech orders from MH with sales above 20000
select * from superstore where category = 'Technology' and state = 'Maharashtra' and sales > 20000 order by sales DESC limit 5;

-- 2 find orders from pune or mumbai, excluding cash payments
select * from superstore where city in ('Pune' , 'Mumbai') and not payment_mode = 'Cash';

-- 3 find top 3 orders with positive profit , excluding furniture
select * from superstore where profit > 0 and category <> 'Furniture' order by profit DESC limit 3;

-- 4 find orders with high sales or high profit 
select * from superstore where sales > 50000 or profit > 8000 order by sales DESC;