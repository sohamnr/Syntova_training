CREATE DATABASE CarShowroomDB;
USE CarShowroomDB;
CREATE TABLE CarShowroom (
    Car_ID VARCHAR(20),
    Brand VARCHAR(50),
    Model VARCHAR(100),
    Fuel_Type VARCHAR(30),
    Transmission VARCHAR(30),
    Model_Year INT,
    Color VARCHAR(30),
    Price DECIMAL(12,2),
    Customer_Name VARCHAR(100),
    City VARCHAR(50),
    Salesperson VARCHAR(100),
    Payment_Mode VARCHAR(30),
    Status VARCHAR(30)
);
INSERT INTO CarShowroom VALUES

('CAR101','Toyota','Corolla','Petrol','Manual',2022,'White',850000,'Rahul Sharma','Pune','Amit','UPI','Sold'),

('CAR102','Hyundai','Creta','Diesel','Manual',2023,'Black',1450000,'Priya Patil','Kolhapur','Neha','Loan','Sold'),

('CAR103','Tata','Nexon EV','Electric','Automatic',2024,'Blue',1600000,NULL,NULL,'Rohit',NULL,'Available'),

('CAR104','Maruti','Swift','Petrol','Manual',2021,'Red',650000,'Amit Verma','Mumbai','Amit','Cash','Sold'),

('CAR105','Kia','Seltos','Petrol','Automatic',2023,'White',1550000,'Sneha Desai','Pune','Rohit','Loan','Sold'),

('CAR106','Honda','City','Petrol','CVT',2022,'Silver',1250000,'Vikas Shah','Sangli','Pooja','UPI','Sold'),

('CAR107','Mahindra','Thar','Diesel','Manual',2024,'Black',1800000,NULL,NULL,'Sneha',NULL,'Available'),

('CAR108','Hyundai','i20','Petrol','Manual',2022,'Grey',780000,'Neha Joshi','Satara','Neha','Card','Sold'),

('CAR109','Toyota','Innova','Diesel','Automatic',2023,'White',2200000,'Karan Mehta','Pune','Amit','Loan','Sold'),

('CAR110','Tata','Punch','Petrol','Manual',2024,'Yellow',720000,NULL,NULL,'Rohit',NULL,'Available'),

('CAR111','Maruti','Baleno','CNG','Manual',2023,'Blue',800000,'Pooja Kulkarni','Kolhapur','Karan','UPI','Sold'),

('CAR112','Kia','Sonet','Diesel','Automatic',2022,'Grey',1100000,'Rohit Kumar','Mumbai','Rohit','Card','Sold'),

('CAR113','Renault','Kiger','Petrol','Manual',2021,'Orange',750000,NULL,NULL,'Pooja',NULL,'Available'),

('CAR114','Mahindra','XUV700','Diesel','Automatic',2024,'Black',2450000,'Anjali Rao','Pune','Sneha','Loan','Sold'),

('CAR115','Honda','Amaze','Petrol','CVT',2023,'Silver',900000,'Suresh Patil','Sangli','Pooja','UPI','Sold'),

('CAR116','Toyota','Fortuner','Diesel','Automatic',2024,'White',4200000,NULL,NULL,'Amit',NULL,'Available'),

('CAR117','Tata','Altroz','Diesel','Manual',2022,'Red',850000,'Akash More','Kolhapur','Sneha','Cash','Sold'),

('CAR118','Hyundai','Venue','Petrol','DCT',2023,'Blue',1150000,'Meena Joshi','Mumbai','Neha','UPI','Sold'),

('CAR119','Maruti','Brezza','Petrol','Manual',2024,'Grey',1050000,'Nikhil Shah','Pune','Karan','Card','Sold'),

('CAR120','Kia','Carens','Diesel','Manual',2023,'Black',1700000,NULL,NULL,'Rohit',NULL,'Available');
select * from CarShowroom;

-- COUNT Function
-- Check total records 
SELECT COUNT(*) FROM CarShowroom;

--  Count all cars
select count(*) as Total_Cars from CarShowroom;

--  Count cars by brand – one brand
SELECT COUNT(*) AS Toyota_Cars FROM CarShowroom WHERE Brand = 'Toyota';

-- Count sold cars
SELECT COUNT(*) AS Sold_Cars FROM CarShowroom WHERE Status = 'Sold';

-- Count available cars
SELECT COUNT(*) AS Available_Cars FROM CarShowroom WHERE Status = 'Available';

-- Count customers
SELECT COUNT(Customer_Name) AS Total_Customers FROM CarShowroom;

-- SUM() Function
--  Calculate total car inventory value
SELECT SUM(Price) AS Total_Inventory_Value FROM CarShowroom;

-- Calculate total sales revenue
SELECT SUM(Price) AS Total_Sales_Revenue FROM CarShowroom WHERE Status = 'Sold';

-- Calculate total revenue from Toyota
SELECT SUM(Price) AS Toyota_Revenue FROM CarShowroom WHERE Brand = 'Toyota' AND Status = 'Sold';

-- Calculate revenue from Pune customers
SELECT SUM(Price) AS Pune_Sales FROM CarShowroom WHERE City = 'Pune';

--  Calculate revenue from Hyundai cars
SELECT SUM(Price) AS hyundai_revenue FROM CarShowroom WHERE Brand = 'Hyundai' AND Status = 'Sold';

-- AVG() Function
--  Calculate average car price
SELECT AVG(Price) AS Average_Car_Price FROM CarShowroom;

-- Calculate average selling price
SELECT AVG(Price) AS Average_Selling_Price FROM CarShowroom WHERE Status = 'Sold';

-- Calculate average Toyota price
SELECT AVG(Price) AS Average_Toyota_Price FROM CarShowroom WHERE Brand = 'Toyota';

-- Calculate average price of petrol cars
SELECT AVG(Price) AS Average_Petrol_Price FROM CarShowroom WHERE Fuel_Type = 'Petrol';

-- Calculate average price of cars manufactured in 2024
SELECT AVG(Price) FROM CarShowroom WHERE Model_Year = 2024;

-- MIN() Function
-- Find the cheapest car
SELECT MIN(Price) AS Minimum_Car_Price FROM CarShowroom;

--  Find the cheapest sold car
SELECT MIN(Price) AS Cheapest_Sold_Car FROM CarShowroom WHERE Status = 'Sold';

-- Find the oldest manufacturing year
SELECT MIN(Model_Year) AS Oldest_Model_Year FROM CarShowroom;

-- Find the cheapest diesel car
SELECT MIN(Price) FROM CarShowroom WHERE Fuel_Type = 'Diesel';

--  Find the minimum price of Hyundai cars
SELECT MIN(Price) FROM CarShowroom WHERE Brand = 'Hyundai';

-- MAX() Function
-- Find the most expensive car
SELECT MAX(Price) AS Maximum_Car_Price FROM CarShowroom;

-- Find the most expensive sold car
SELECT MAX(Price) FROM CarShowroom WHERE Status = 'Sold';

--  Find the latest manufacturing year
SELECT MAX(Model_Year) AS Latest_Model_Year FROM CarShowroom;

-- Find the most expensive Toyota car
SELECT MAX(Price) FROM CarShowroom WHERE Brand = 'Toyota';

--  Find the highest-priced electric car
SELECT MAX(Price) FROM CarShowroom WHERE Fuel_Type = 'Electric';

-- LIMIT CLAUSE
-- Display first 5 cars
SELECT * FROM CarShowroom LIMIT 5;

--  Display top 5 expensive cars
SELECT * FROM CarShowroom ORDER BY Price DESC LIMIT 5;

--  Display 3 cheapest cars
SELECT * FROM CarShowroom ORDER BY Price ASC LIMIT 3;

--  Display 5 sold cars
SELECT * FROM CarShowroom WHERE Status = 'Sold' LIMIT 5;

-- LIMIT with OFFSET
SELECT * FROM CarShowroom LIMIT 5 OFFSET 5;

-- Part B – LIMIT and LIKE
-- 1. Display the first 5 records
select * from CarShowroom limit 5;

--  2. Find the top 5 expensive cars.
SELECT * FROM CarShowroom ORDER BY Price DESC LIMIT 5;

-- 3. Find the 3 cheapest sold cars.
select * from CarShowroom  where status = 'Sold' order by price ASC limit 3;

-- Part C – GROUP BY
-- 1. Count cars brand-wise.
select Brand, count(*) from CarShowroom as brands_count group by Brand; 
-- 2. Calculate total inventory value brand-wise.
select Brand, sum(Price) as total_cost from CarShowroom group by Brand; 
-- 3. Calculate average car price by fuel type.
select Fuel_Type, avg(Price) as avg_fuel_cost from CarShowroom group by Fuel_Type;
-- 4. Count sold cars city-wise.
select City, count(*) from CarShowroom where status = 'Sold' group by City;
-- 5. Calculate salesperson-wise revenue.
select Salesperson, sum(Price) as total_revenue from CarShowroom where status = 'Sold' group by Salesperson;
-- 6. Find the maximum car price for each brand.
select Brand, MAX(Price) as max_price from CarShowroom group by Brand;
-- 7. Count cars by transmission type.
select  Transmission,  count(*) as transmission_types from CarShowroom group by Transmission; 

-- Part D – HAVING
--  1. Find brands having more than 2 cars.
select Brand, count(*) as more_than_2_cars from CarShowroom group by Brand having count(*) > 2;
-- 2. Find fuel types having more than 5 cars.
select Fuel_Type, count(*) as more_than_5 from CarShowroom group by Fuel_Type having count(*) > 5;
-- 3. Find salespeople who sold at least 2 cars.
select Salesperson, count(*)  as sold_cars_count from CarShowroom where status = 'Sold' group by Salesperson having count(*) >= 2;
--  4. Find brands with average car price greater than ₹10 lakh.
select Brand, AVG(Price) as car_avg_price from CarShowroom group by Brand having AVG(Price) > 1000000;
--  5. Find cities generating more than ₹15 lakh in revenue.
select City, sum(Price) as revenue from CarShowroom where status = 'Sold' group by City having sum(Price) > 1500000;
-- 6. Find brands with total sold revenue above ₹20 lakh.
select Brand, sum(Price) as total_revenue from CarShowroom where status = 'Sold' group by Brand having sum(Price) > 2000000;
-- 7. Find fuel types with average sold car price above ₹10 lakh.
select Fuel_Type, AVG(Price) as avg_sold_price from CarShowroom where status = 'Sold' group by Fuel_type having AVG(Price) > 1000000;


-- DISTINCT
-- 1 Find all unique car brands
select distinct Brand from CarShowroom;

-- 2: Find unique fuel types
select distinct Fuel_Type from CarShowroom;

-- 3: Find unique cities
select distinct City from CarShowroom;

-- 4  Find unique transmission types
select distinct Transmission from CarShowroom;

-- 5: Find unique payment modes
SELECT DISTINCT Payment_Mode FROM CarShowroom;

-- DISTINCT on Multiple Columns
-- 1 Find unique brand and fuel combinations
SELECT DISTINCT Brand, Fuel_Type FROM CarShowroom;

--  2: Find unique cities and payment modes
SELECT DISTINCT City, Payment_Mode FROM CarShowroom;

--  3: Find unique salesperson and brand combinations
SELECT DISTINCT Salesperson, Brand FROM CarShowroom;

-- DISTINCT WITH COUNT
-- 1: Count unique car brands
SELECT COUNT(DISTINCT Brand) AS Total_Brands FROM CarShowroom;

-- 2: Count unique cities
SELECT COUNT(DISTINCT City) AS Total_Cities FROM CarShowroom;

-- 3: Count unique fuel types
SELECT COUNT(DISTINCT Fuel_Type) AS Total_Fuel_Types FROM CarShowroom;

-- 4: Count unique salespeople
SELECT COUNT(DISTINCT Salesperson) AS Total_Salespeople FROM CarShowroom;

-- DISTINCT with WHERE
-- 1: Find unique brands of sold cars
SELECT DISTINCT Brand FROM CarShowroom WHERE Status = 'Sold';

-- 2: Find unique cities where customers purchased cars
SELECT DISTINCT City FROM CarShowroom WHERE Status = 'Sold';

-- 3: Find unique fuel types for available cars
SELECT DISTINCT Fuel_Type FROM CarShowroom WHERE Status = 'Available';

-- DISTINCT with ORDER BY
-- 1 sort unique results.
SELECT DISTINCT Brand FROM CarShowroom ORDER BY Brand ASC;

-- 2 Find unique fuel types in descending alphabetical order:
SELECT DISTINCT Fuel_Type FROM CarShowroom ORDER BY Fuel_Type DESC;

-- DISTINCT vs GROUP BY
-- 1: Find how many different car brands the showroom handles.
SELECT COUNT(DISTINCT Brand) AS Brand_Count FROM CarShowroom;

-- 2 Find how many different cities customers come from.
SELECT COUNT(DISTINCT City) AS Customer_Cities FROM CarShowroom WHERE Status = 'Sold';

-- 3
SELECT Brand, SUM(Price) AS Total_Revenue FROM CarShowroom WHERE Status = 'Sold' GROUP BY Brand;

-- 4  Find all unique brands of diesel cars.
SELECT DISTINCT Brand FROM CarShowroom WHERE Fuel_Type = 'Diesel' ORDER BY Brand;

-- 5  Find different combinations of brand and transmission among sold cars.
SELECT DISTINCT Brand, Transmission FROM CarShowroom WHERE Status = 'Sold';

-- 6  Find the number of unique car models sold.
SELECT COUNT(DISTINCT Model) AS Unique_Models_Sold FROM CarShowroom WHERE Status = 'Sold';