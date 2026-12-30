create database market_store;
use market_store;

create table store_items(
product_id int,
products_name varchar(20),
supplier_id int,
category_id int,
unit varchar(20),
price decimal(10,2)
);

create table store_suppliers(
supplier_id int,
supplier_name varchar(50),
contact_name varchar(50),
address varchar(50),
city varchar (20),
postal_code varchar(20),
country varchar(15)
);

insert into store_items values 
(1, 'chais', 1, 1, '10 boxes * 20 bags', 18),
(2, 'chang', 1, 1, '24-12oz bottles', 19),
(3, 'aniseed syrup',1, 2, '12- 550ml bottles', 10),
(4, 'chefanton cajunsyrup' ,2, 2, '48 - 6oz jars', 22),
(5, 'chef anton gumbo mix', 2,2 ,'36 boxes', 21.50);

insert into store_suppliers values
(1,'Exotic Liquid', 'Charlotte Cooper', '49 Gilbert St.' ,'London' ,'EC1 4SD','UK'),
(2,'New Orleans Cajun Delights', 'Shelley Burke' ,'P.O. Box 78934', 'New Orleans' ,'70117','USA'),
(3, 'Grandma Kelly Homestead', 'Regina Murphy', '707 Oxford Rd', 'Ann Arbor', '48104', 'USA'),
(4, 'Tokyo Traders', 'Yoshi Nagase', '9-8 Sekimai Musashino-shi', 'Tokyo', '100' ,'Japan');

select * from store_items;
select * from store_suppliers;

-- checks if any suppliers has a product with a price lower than 20. If the subquery evaluates to TRUE; 
-- list the suppliers with a product price less than 20:
SELECT supplier_name FROM store_suppliers
WHERE EXISTS (
  SELECT products_name
  FROM store_items
  WHERE store_items.supplier_id = store_suppliers.supplier_id AND Price < 20
);
-- 1 Find suppliers whose supplier ID exists in the store_items table.
SELECT * FROM store_suppliers s
WHERE EXISTS (
    SELECT *
    FROM store_items i
    WHERE i.supplier_id = s.supplier_id
);

-- 2 – Find suppliers who do NOT supply products (NOT EXISTS)
SELECT * FROM store_suppliers s
WHERE NOT EXISTS (
    SELECT *
    FROM store_items i
    WHERE i.supplier_id = s.supplier_id
);

-- 3 – Find products supplied by suppliers from the USA
SELECT * FROM store_items i
WHERE EXISTS (
    SELECT *
    FROM store_suppliers s
    WHERE s.supplier_id = i.supplier_id
    AND s.country = 'USA'
);

-- 4 – Find products with a price greater than 20 and an existing supplier
SELECT * FROM store_items i
WHERE price > 20
AND EXISTS (
    SELECT *
    FROM store_suppliers s
    WHERE s.supplier_id = i.supplier_id
);

-- 5 – Check EXISTS directly using SELECT
SELECT EXISTS (
    SELECT *
    FROM store_items
    WHERE supplier_id = 1
) AS result;