-- Mini Project – Car Showroom Sales Analysis

create database sales_analysis;
use sales_analysis;

CREATE TABLE car_data (
    Car_ID VARCHAR(20) PRIMARY KEY,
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

INSERT INTO car_data VALUES
('AW101','Skoda','Slavia','Petrol','Automatic',2024,'Red',1450000,'Ishaan Joshi','Pune','Priya','Loan','Sold'),

('AW102','Volkswagen','Virtus','Petrol','Manual',2023,'White',1250000,'Aarav Kulkarni','Mumbai','Rahul','UPI','Sold'),

('AW103','MG','Hector','Petrol','Automatic',2025,'Black',1950000,'Aditya Patil','Nashik','Sneha','Loan','Sold'),

('AW104','Toyota','Hyryder','Hybrid','Automatic',2024,'Silver',1850000,'Meera Shah','Nashik','Amit','Loan','Sold'),

('AW105','Jeep','Compass','Diesel','Automatic',2023,'Green',2450000,'Rohan Patil','Kolhapur','Priya','Loan','Sold'),

('AW106','Citroen','C3','Petrol','Manual',2022,'Blue',650000,'Siddharth More','Sangli','Rahul','Cash','Sold'),

('AW107','BYD','Atto 3','Electric','Automatic',2025,'Grey',2490000,'Ananya Desai','Pune','Sneha','Loan','Sold'),

('AW108','Nissan','Magnite','Petrol','Manual',2023,'Orange',780000,'Ananya Desai','Pune','Amit','UPI','Sold'),

('AW109','Renault','Triber','Petrol','Manual',2022,'White',720000,'Kunal Mehta','Mumbai','Priya','Card','Sold'),

('AW110','Mahindra','Scorpio N','Diesel','Automatic',2025,'Black',2150000,'Vivek Jadhav','Satara','Rahul','Loan','Sold'),

('AW111','Honda','Elevate','Petrol','CVT',2024,'Blue',1420000,'Tanvi Joshi','Satara','Sneha','UPI','Sold'),

('AW112','Tata','Harrier','Diesel','Automatic',2024,'Red',2250000,'Varun Shah','Pune','Amit','Loan','Sold'),

('AW113','Maruti Suzuki','Grand Vitara','Hybrid','Automatic',2025,'Silver',1750000,'Sakshi Kulkarni','Mumbai','Priya','Card','Sold'),

('AW114','Hyundai','Verna','Petrol','DCT',2023,'Black',1600000,'Sahil Patil','Navi Mumbai','Rahul','UPI','Sold'),

('AW115','Kia','Carens','Diesel','Manual',2024,'White',1550000,'Diya Kulkarni','Kolhapur','Sneha','Card','Sold'),

('AW116','BMW','2 Series Gran Coupe','Petrol','Automatic',2025,'Blue',4650000,'Nikhil Desai','Pune','Amit','Loan','Sold'),

('AW117','Mercedes-Benz','A-Class Limousine','Petrol','Automatic',2023,'Grey',4550000,'Nikhil Desai','Pune','Priya','Loan','Sold'),

('AW118','Audi','Q3','Petrol','Automatic',2024,'White',4850000,'Sana Mehta','Mumbai','Rahul','Loan','Sold'),

('AW119','Tata','Tiago EV','Electric','Automatic',2025,'Yellow',1050000,'Omkar Jadhav','Sangli','Sneha','UPI','Sold'),

('AW120','Mahindra','XUV 3XO','Petrol','Automatic',2024,'Red',1250000,'Omkar Jadhav','Nashik','Amit','UPI','Sold');
select * from car_data;

-- BUSINESS REQ
-- 1 Cars in Inventory
select count(*) as total_cars from car_data;

-- 2 What is total inventory value
select sum(Price) as total_iventory_value from car_data;

-- 3 what is avg selling price
select avg(Price) as avg_sp from car_data;

-- 4 which is the cheapest car
select min(Price) as cheapest from car_data;

-- 5 which is the most expensive car
select max(Price) as expensive from car_data;

-- 6 top 5 expensive car
select * from car_data order by Price DESC limit 5;

-- 7 which car model conatains particular key word
select Brand, Model from car_data where Model like 'S%';

-- 8 which car brand sell the most cars
select Brand, count(*) as most_selling_brand from car_data where status = 'Sold' group by Brand order by most_selling_brand DESC;

-- 9 which brand generate most revenue
select Brand, sum(Price) as revenue from car_data where status = 'Sold' group by Brand;

-- 10 which salesperson perform best
select Salesperson, count(*) as best_performance from car_data where status = 'Sold' group by Salesperson having count(*) > 4;