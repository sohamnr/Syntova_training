CREATE DATABASE CarShowroom1;
USE CarShowroom1;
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

-- CASE WHEN
-- 1 Categorize Cars Based on Price 
-- Business requirement: The showroom manager wants to classify cars into Budget, Mid Range, Premium and Luxury categories.

select Brand, Model, Price ,
				CASE WHEN Price >= 2000000 THEN 'Luxury' 
                WHEN Price >= 1000000 THEN 'Premium' 
				WHEN Price >= 700000 THEN 'Mid Range'
                ELSE 'Budget'
                END AS Car_Category from Carshowroom;
                
-- Example 2 – Categorize Cars by Model Year
SELECT
    Brand,
    Model,
    Model_Year,
    CASE
        WHEN Model_Year >= 2024 THEN 'Latest'
        WHEN Model_Year >= 2023 THEN 'Recent'
        WHEN Model_Year >= 2022 THEN 'Moderate'
        ELSE 'Older'
    END AS Vehicle_Age_Category
FROM CarShowroom;

-- Example 3 – Classify Fuel Types
select Brand, Model, Fuel_Type,
		CASE 
        WHEN Fuel_Type = 'Electric' THEN 'EcoFriendly'
        WHEN Fuel_Type = 'CNG' THEN 'Alternative Fuel'
        WHEN Fuel_Type = 'Petrol' THEN 'Conventional Fuel'
        WHEN Fuel_Type = 'Diesel' THEN 'Conventional Fuel'
        ELSE 'Other'
        END AS Fuel_Category from CarShowroom;
        
-- Example 4 – Classify Car Availability
SELECT Car_ID, Brand,Model, Status,
    CASE
        WHEN Status = 'Sold' THEN 'Completed'
        WHEN Status = 'Available' THEN 'In Stock'
        ELSE 'Unknown Status'
    END AS Inventory_Status
FROM CarShowroom;

-- CASE WHEN with Multiple Conditions
--  1 – Identify Premium Petrol Cars
SELECT Brand, Model, Fuel_Type, Price,
    CASE
        WHEN Price >= 1000000
        AND Fuel_Type = 'Petrol'
        THEN 'Premium Petrol'
        ELSE 'Other Category'
    END AS Car_Type
FROM CarShowroom;

-- 2 – Identify Expensive Available Cars
SELECT Brand, Model, Price, Status,
    CASE
        WHEN Price > 1500000
        AND Status = 'Available'
        THEN 'Priority Stock'
        ELSE 'Normal Stock'
    END AS Stock_Category
FROM CarShowroom;

--  3 – Identify Luxury or Electric Cars
SELECT Brand, Model, Price, Fuel_Type,
    CASE
        WHEN Price >= 2000000
        OR Fuel_Type = 'Electric'
        THEN 'Special Category'
        ELSE 'Regular Category'
    END AS Classification
FROM CarShowroom;

-- 4
select Brand, Model, 
CASE WHEN Brand = 'Toyota' THEN 'Relaible'
ELSE 'Other'
END AS long_termer
from CarShowroom;

-- CASE WHEN COUNT
-- 1 Count how many cars are sold and how many are available.
select 
count(case when status = 'sold' then 1 end) as total_sold,
count(case when status = 'available' then 1 end) as total_available
from CarShowroom;

-- CASE WHEN SUM
-- Business requirement: Calculate total revenue from sold cars and the value of available inventory separately.
SELECT 
SUM(CASE WHEN Status = 'Sold' THEN Price ELSE 0 END) AS Total_Revenue,
SUM(CASE WHEN Status = 'Available' THEN Price ELSE 0 END) AS Available_Inventory_Value
FROM CarShowroom;

-- CASE WHEN with GROUP BY
-- Business requirement: Calculate brand-wise sold and available car counts.
SELECT Brand,
COUNT(CASE WHEN Status = 'Sold' THEN 1 END) AS Sold_Cars,
COUNT(CASE WHEN Status = 'Available' THEN 1 END) AS Available_Cars
FROM CarShowroom
GROUP BY Brand;

-- CASE WHEN with AVG()
-- Calculate average car prices for sold and available vehicles.
SELECT
AVG(CASE WHEN Status = 'Sold' THEN Price END) AS Average_Selling_Price,
AVG(CASE WHEN Status = 'Available' THEN Price END) AS Average_Stock_Price
FROM CarShowroom;

-- CASE WHEN with ORDER BY
-- Business requirement: Show luxury cars first, followed by premium and other categories.
SELECT
    Brand,
    Model,
    Price
FROM CarShowroom
ORDER BY
    CASE
        WHEN Price >= 2000000 THEN 1
        WHEN Price >= 1000000 THEN 2
        WHEN Price >= 700000 THEN 3
        ELSE 4
    END,
    Price DESC;
    
-- A. Searched CASE
-- Used when you need different conditions and comparisons.
SELECT
    Brand,
    Price,
    CASE
        WHEN Price >= 2000000 THEN 'Luxury'
        WHEN Price >= 1000000 THEN 'Premium'
        ELSE 'Budget'
    END AS Category
FROM CarShowroom;

-- B. Simple CASE
-- Used when comparing one expression against specific values.
SELECT
    Brand,
    Fuel_Type,
    CASE Fuel_Type
        WHEN 'Petrol' THEN 'Petrol Vehicle'
        WHEN 'Diesel' THEN 'Diesel Vehicle'
        WHEN 'Electric' THEN 'Electric Vehicle'
        WHEN 'CNG' THEN 'CNG Vehicle'
        ELSE 'Other'
    END AS Fuel_Description
FROM CarShowroom;
