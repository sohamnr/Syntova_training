-- MY SQL WILDCARDS
create database products;
use products;

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    brand VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

INSERT INTO Product VALUES
(1, 'iPhone 15', 'Mobile', 'Apple', 65000, 10),
(2, 'iPhone 16 Pro', 'Mobile', 'Apple', 120000, 5),
(3, 'Samsung Galaxy S24', 'Mobile', 'Samsung', 75000, 15),
(4, 'Samsung Galaxy A15', 'Mobile', 'Samsung', 18000, 20),
(5, 'Dell Inspiron 15', 'Laptop', 'Dell', 55000, 8),
(6, 'Dell XPS 13', 'Laptop', 'Dell', 110000, 4),
(7, 'HP Pavilion 15', 'Laptop', 'HP', 60000, 12),
(8, 'HP Victus Gaming', 'Laptop', 'HP', 85000, 6),
(9, 'Sony Headphones', 'Accessories', 'Sony', 8000, 25),
(10, 'Sony Bluetooth Speaker', 'Accessories', 'Sony', 5000, 30),
(11, 'Boat Airdopes 141', 'Accessories', 'Boat', 1500, 50),
(12, 'Boat Smart Watch', 'Wearable', 'Boat', 2500, 35),
(13, 'Apple Watch Series 9', 'Wearable', 'Apple', 45000, 7),
(14, 'Logitech Wireless Mouse', 'Accessories', 'Logitech', 1200, 40),
(15, 'Logitech Keyboard', 'Accessories', 'Logitech', 2500, 18);

select * from Product;

-- Percentage (%) wildcard examples
--  1: Products starting with 'iPhone'
select * from Product where product_name like 'iPhone%';
-- 2 Products ending with '15'
select * from Product where product_name like '%15';
-- 3: Products containing 'Galaxy'
select * from Product where product_name like '%Galaxy%';
-- 4  Brands starting with 'S'
select * from Product where product_name like 'S%';
-- 5  Products containing 'Wireless'
select * from Product where product_name like '%Wireless%';

-- Underscore (_) wildcard examples
-- 6: Product names with exactly five characters
select * from Product where product_name like '_____';
-- 7: Brand names where the second character is 'p'
select * from Product where product_name like '_p%';
--  8: Product names starting with 'H' followed by any one character and then Pavillion.
select * from Product where product_name like 'H_ Pavilion%';
-- 9: Products that do not start with 'Samsung'
select * from Product where product_name not like 'Samsung%';
-- 10: Brands that contain 'o'
select * from Product where product_name like '%o%';
-- 11: Brands that do not contain 'o'
select * from Product where product_name not like '%o%';
-- 12: Products starting with 'S' and price above ₹10,000
select * from Product where product_name like 'S%' and price > 10000;
-- 13: Products containing 'Apple' or 'Samsung' brand
select * from Product where brand like 'Samsung%' or brand like 'Apple%';
-- 14: Products containing 'Pro' with price below ₹150,000
select * from Product where product_name like '%Pro%' and price < 150000;
-- 15: Products with names containing 'a' and stock greater than 10 
select * from Product where product_name like '%a%' and stock > 10;

-- Display products whose names start with 'Samsung'
select * from Product where product_name like 'Samsung%';
-- Display products whose names end with '15'
select * from Product where product_name like '%15';
-- Find products containing the word 'Apple'
select * from Product where product_name like '%Apple%';
-- Display brands starting with the letter 'B'.
select * from Product where brand like 'B%';
-- Find products containing the word 'Wireless'.
select * from Product where product_name like '%Wireless%';
-- Display products whose names start with 'S' and end with '4'.
select * from Product where product_name like 'S%' and product_name like '%4';
-- Find products whose brand name contains the letter 'o'
select * from Product where brand like '%o%';
-- Display products whose names have exactly 10 characters.
select * from Product where product_name like '__________';
-- Find products whose second character is 'o'
select * from Product where product_name like '_o%';
-- Display products that do not start with 'Apple'
select * from Product where product_name not like 'Apple%';
-- Find products containing 'Galaxy' with price greater than 20,000.
select * from Product where product_name like '%Galaxy%' and price > 20000;
-- Display products whose names start with either 'D' or 'H'
select * from Product where product_name like 'D%' or product_name like 'H%';
-- Find products whose brand starts with 'L' and stock is greater than 20
select * from product where product_name like 'L%' and stock > 20;
-- Display products whose names contain 'a' but do not contain 'Pro'
select * from Product where product_name like '%a%' and product_name not like '%Pro%';
-- Find products whose names start with any character, followed by 'P', and contain '15' at the end.
select * from Product where product_name like '_p%15';
