create database e_commerce;
use e_commerce;

create table orders(
    order_id INT ,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    product_name VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2),
    order_date DATE,
    payment_mode VARCHAR(30),
    order_status VARCHAR(30)
);

INSERT INTO orders VALUES
(1, 'Rahul', 'Mumbai', 'Laptop', 'Electronics', 1, 55000, '2026-01-01', 'UPI', 'Delivered'),
(2, 'Priya', 'Pune', 'Smartphone', 'Electronics', 2, 20000, '2026-01-02', 'Card', 'Delivered'),
(3, 'Amit', 'Delhi', 'Shoes', 'Fashion', 1, 2500, '2026-01-03', 'COD', 'Pending'),
(4, 'Sneha', 'Mumbai', 'Headphones', 'Electronics', 2, 3000, '2026-01-04', 'UPI', 'Delivered'),
(5, 'Vikas', 'Pune', 'T-Shirt', 'Fashion', 3, 800, '2026-01-05', 'Card', 'Cancelled'),
(6, 'Anjali', 'Bangalore', 'Laptop', 'Electronics', 1, 60000, '2026-01-06', 'UPI', 'Delivered'),
(7, 'Rohit', 'Delhi', 'Watch', 'Accessories', 2, 4000, '2026-01-07', 'COD', 'Pending'),
(8, 'Pooja', 'Mumbai', 'Jeans', 'Fashion', 2, 1800, '2026-01-08', 'Card', 'Delivered'),
(9, 'Karan', 'Pune', 'Smartphone', 'Electronics', 1, 25000, '2026-01-09', 'UPI', 'Delivered'),
(10, 'Meera', 'Bangalore', 'Handbag', 'Accessories', 1, 3500, '2026-01-10', 'COD', 'Cancelled'),
(11, 'Sahil', 'Delhi', 'Shoes', 'Fashion', 2, 3000, '2026-01-11', 'UPI', 'Delivered'),
(12, 'Kavita', 'Mumbai', 'Watch', 'Accessories', 1, 5000, '2026-01-12', 'Card', 'Pending'),
(13, 'Nikhil', 'Pune', 'Headphones', 'Electronics', 3, 2500, '2026-01-13', 'UPI', 'Delivered'),
(14, 'Riya', 'Bangalore', 'T-Shirt', 'Fashion', 2, 1000, '2026-01-14', 'COD', 'Delivered'),
(15, 'Arjun', 'Delhi', 'Laptop', 'Electronics', 1, 58000, '2026-01-15', 'Card', 'Pending');

CREATE TABLE customers (
    customer_id INT,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15)
);
CREATE TABLE payments (
    payment_id INT,
    order_id INT,
    amount DECIMAL(10,2),
    payment_status VARCHAR(30),
    transaction_date DATE
);

INSERT INTO customers VALUES
(1, 'Rahul', 'rahul@gmail.com', '9876543210'),
(2, 'Priya', 'priya@gmail.com', '9876543211'),
(3, 'Amit', 'amit@gmail.com', '9876543212'),
(4, 'Sneha', 'sneha@gmail.com', '9876543213'),
(5, 'Vikas', 'vikas@gmail.com', '9876543214'),
(6, 'Anjali', 'anjali@gmail.com', '9876543215'),
(7, 'Rohit', 'rohit@gmail.com', '9876543216'),
(8, 'Pooja', 'pooja@gmail.com', '9876543217'),
(9, 'Karan', 'karan@gmail.com', '9876543218'),
(10, 'Meera', 'meera@gmail.com', '9876543219'),
(11, 'Varun', 'varun@gmail.com', '9876543220');

INSERT INTO payments VALUES
(501, 1, 55000, 'Successful', '2026-01-01'),
(502, 2, 40000, 'Successful', '2026-01-02'),
(503, 3, 2500, 'Pending', '2026-01-03'),
(504, 4, 6000, 'Successful', '2026-01-04'),
(505, 5, 2400, 'Refunded', '2026-01-05'),
(506, 6, 60000, 'Successful', '2026-01-06'),
(507, 7, 8000, 'Pending', '2026-01-07'),
(508, 8, 3600, 'Successful', '2026-01-08'),
(509, 9, 25000, 'Successful', '2026-01-09'),
(510, 10, 3500, 'Refunded', '2026-01-10'),
(511, 11, 6000, 'Successful', '2026-01-11'),
(512, 12, 5000, 'Pending', '2026-01-12'),
(513, 13, 7500, 'Successful', '2026-01-13'),
(514, 14, 2000, 'Successful', '2026-01-14');

select * from orders;
select * from customers;
select * from payments;

-- Part A – Basic Data Exploration
-- 1 The business manager wants to view all order records.
select * from orders;
-- 2 The marketing team wants only customer names and their cities.
select customer_name, city from orders;
-- 3 Identify all unique product categories available in the store.
select distinct category from orders;
-- 4 Identify all unique cities from which customers have placed orders.
select distinct city from orders;
-- 5 The company wants to identify all orders placed using UPI.
select * from orders where payment_mode = 'UPI';

-- Part B – Filtering and Sorting
-- 6 Find all orders where the product price is greater than ₹10,000.
select * from orders where price > 10000;
-- 7 Identify orders placed by customers from Pune.
select * from orders where city = 'Pune';
-- 8. Find all orders with a quantity greater than or equal to 2.
select * from orders where quantity >= 2;
-- 9. Identify orders that are either Delivered or Pending.
select * from orders where order_status = 'Delivered' or order_status = 'Pending';
-- 10. Display all orders from the most expensive product to the least expensive.
select * from orders order by Price DESC;
-- 11. Find customers whose names start with the letter A.
select * from orders where customer_name like 'A%';

-- Part C – Sales Performance Analysis
-- 12. Calculate the total number of orders received by the company.
select count(*) as total_orders from orders;
-- 13. Calculate the total quantity of products sold across all orders.
select sum(quantity) as total_quantity from orders;
-- 14. Calculate the average product price.
select avg(price) as avg_price from orders;
-- 15. Identify the highest and lowest product prices.
select min(price), max(price) from orders;
-- 16. Calculate the total sales value for all orders.
select sum(price * quantity) as total_sales_value from orders;
-- 17. Calculate the total number of orders in each product category.
select category, count(*) as total_orders from orders group by category;
-- 18. Calculate the total sales value generated by each city.
select city, sum(price * quantity) as total_value from orders group by city;
-- 19. Identify the city generating the highest sales value.
select city, sum(price * quantity) as total_value from orders group by city order by sum(price) DESC;
-- 20. Calculate the number of orders placed using each payment mode.
select payment_mode, count(*) as total_orders from orders group by payment_mode;

-- Part D – Business Classification
-- 21. The marketing team wants to classify products into price categories
select product_name, category, price, 
case when price < 2000 then 'Budget'
     when price between 2000 and 10000 then 'Midrange'
     else 'Premium' 
     end as price_categories
     from orders order by Price desc;

-- 22. The operations team wants to classify orders into: Completed: Delivered, In Progress: Pending, Cancelled: Cancelled.
select product_name, order_status, 
      case when order_status = 'Delivered' then 'Completed' 
      when order_status = 'Pending' then 'In Progress'
      else 'Cancelled'
      end as delivery_status from orders;
      
-- 23. The company wants to display each product's total order value based on its quantity and unit price.
select product_name, sum(price * quantity) as total_order_values from orders group by product_name;

-- Part E – Advanced Business Analysis
-- 24. Identify the top five most expensive products.
select product_name, price from orders order by price DESC limit 5;
-- 25. Display the next five orders after skipping the first five, sorted by order date.
select product_name, order_date from orders order by order_date ASC limit 5 offset 5;
-- 26. Identify product categories having more than three orders.
select category, count(*) as orders_more_than_3 from orders group by category having count(*) > 3;
-- 27. Find cities where the average product price is greater than ₹10,000.
select city, avg(price) as avg_product_price from orders group by city having avg(price) > 10000 order by avg(price) desc;
-- 28. Identify the top three product categories based on total sales value.
select category, sum(price * quantity) as total_sales_values from orders group by category order by sum(price) DESC limit 3;

-- Part F – Database Modification
-- 29. A new customer named Varun from Nashik has purchased a smartphone. Add his order with order ID 16, quantity 1, price ₹22,000, order date 2026-01-16, payment mode UPI and status Delivered.
insert into orders values (16, 'Varun', 'Nashik', 'Smartphone', 'Electronics' , 1, 22000, '2026-02-17', 'UPI', 'Delivered' );
-- 30. Customer Priya's order status has changed from Delivered to Pending due to a delivery issue. Update the order information.
update orders set order_status = 'Pending' where order_id = '2';
-- 31. An order was mistakenly registered with order ID 16. After verifying the duplicate test record, remove it without affecting the genuine customer order.
delete from orders where order_id = '16';

-- Left Join
-- Display all registered customers and their orders, including customers who have never placed an order.
select c.customer_name, c.email, o.product_name, o.order_status from customers c left join orders o on c.customer_name = o.customer_name;

-- Right Join
-- Display all payment transactions along with the corresponding customer and order details.
select p.payment_id, p.order_id, o.customer_name, o.product_name, p.amount, p.payment_status from orders o right join payments p on o.order_id = p.order_id;

-- Cross join
--  Generate all possible combinations of registered customers and available payment statuses.
select c.customer_name, p.payment_status from customers c cross join payments p;
