create database warehousedb;
use warehousedb;

CREATE TABLE Warehouse_A_Stock (
    Product_ID VARCHAR(20),
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Unit_Price DECIMAL(10,2),
    Stock_Quantity INT
);

CREATE TABLE Warehouse_B_Stock (
    Product_ID VARCHAR(20),
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Unit_Price DECIMAL(10,2),
    Stock_Quantity INT
);

INSERT INTO Warehouse_A_Stock VALUES
('P101', 'Wireless Mouse', 'Electronics', 650, 40),
('P102', 'Keyboard', 'Electronics', 1200, 25),
('P103', 'USB-C Cable', 'Accessories', 250, 100),
('P104', 'Laptop Stand', 'Accessories', 900, 18),
('P105', 'Office Chair', 'Furniture', 4500, 12),
('P106', 'Monitor 24 inch', 'Electronics', 8500, 8),
('P107', 'Webcam', 'Electronics', 1800, 15),
('P108', 'Notebook Pack', 'Stationery', 300, 60);

INSERT INTO Warehouse_B_Stock VALUES
('P201', 'Wireless Mouse', 'Electronics', 650, 22),
('P202', 'Keyboard', 'Electronics', 1200, 30),
('P203', 'USB-C Cable', 'Accessories', 250, 75),
('P204', 'Bluetooth Speaker', 'Electronics', 2200, 10),
('P205', 'Desk', 'Furniture', 6200, 5),
('P206', 'Pen Set', 'Stationery', 150, 80),
('P207', 'Laptop Stand', 'Accessories', 900, 14);

SELECT * FROM Warehouse_A_Stock;
SELECT * FROM Warehouse_B_Stock;

-- UNION Operator (gives Unique values)
--  1 – Combine products from both warehouses
SELECT Product_Name, Category, Unit_Price FROM Warehouse_A_Stock
UNION
SELECT Product_Name, Category, Unit_Price FROM Warehouse_B_Stock;

-- 2 – Combine unique product names
SELECT Product_Name FROM Warehouse_A_Stock
UNION
SELECT Product_Name FROM Warehouse_B_Stock;

-- 3 – Combine unique product categories
SELECT Category FROM Warehouse_A_Stock
UNION
SELECT Category FROM Warehouse_B_Stock;

-- 4 – Combine products with prices above ₹1,000 (Filter)
SELECT Product_Name, Unit_Price FROM Warehouse_A_Stock WHERE Unit_Price > 1000
UNION
SELECT Product_Name, Unit_Price FROM Warehouse_B_Stock WHERE Unit_Price > 1000;

--  5 – Combine unique product names and sort them (Sorting)
SELECT Product_Name FROM Warehouse_A_Stock
UNION
SELECT Product_Name FROM Warehouse_B_Stock
ORDER BY Product_Name ASC;

-- Union All Operator (Gives all values)
--  1 – Combine all products
SELECT Product_Name, Category, Unit_Price FROM Warehouse_A_Stock
UNION ALL
SELECT Product_Name, Category, Unit_Price FROM Warehouse_B_Stock;

-- 2 – Combine all product names
SELECT Product_Name FROM Warehouse_A_Stock
UNION ALL
SELECT Product_Name FROM Warehouse_B_Stock;

-- 3 – Combine all product categories
SELECT Category FROM Warehouse_A_Stock
UNION ALL
SELECT Category FROM Warehouse_B_Stock;

-- 4 – Combine products with prices above ₹1,000
SELECT Product_Name, Unit_Price FROM Warehouse_A_Stock WHERE Unit_Price > 1000
UNION ALL
SELECT Product_Name, Unit_Price FROM Warehouse_B_Stock WHERE Unit_Price > 1000;

--  Combine all records and sort by price
SELECT Product_Name, Unit_Price FROM Warehouse_A_Stock
UNION ALL
SELECT Product_Name, Unit_Price FROM Warehouse_B_Stock
ORDER BY Unit_Price DESC;

-- UNION ALL with Warehouse Identification
SELECT 'Pune' AS Warehouse, Product_Name, Category, Unit_Price, Stock_Quantity FROM Warehouse_A_Stock
UNION ALL
SELECT 'Mumbai' AS Warehouse, Product_Name, Category, Unit_Price, Stock_Quantity FROM Warehouse_B_Stock;

-- UNION with Aggregate Functions
-- 1 – Warehouse-wise total stock
SELECT 'Pune' AS Warehouse, SUM(Stock_Quantity) AS Total_Stock FROM Warehouse_A_Stock
UNION ALL
SELECT 'Mumbai', SUM(Stock_Quantity) FROM Warehouse_B_Stock;

-- 2 – Warehouse-wise average product price
SELECT 'Pune' AS Warehouse, AVG(Unit_Price) AS Average_Price FROM Warehouse_A_Stock
UNION ALL
SELECT 'Mumbai', AVG(Unit_Price) FROM Warehouse_B_Stock; 

--  3 – Warehouse-wise product count
SELECT 'Pune' AS Warehouse, COUNT(*) AS Total_Products FROM Warehouse_A_Stock
UNION ALL
SELECT 'Mumbai' AS Warehouse, COUNT(*) FROM Warehouse_B_Stock;