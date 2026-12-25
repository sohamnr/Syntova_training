CREATE database select_distinct_ex;
USE select_distinct_ex;
create table customer(
customerid int,
customername varchar(100),
contactname varchar(100),
address varchar(200),
city varchar(100),
postalcode varchar(50),
country varchar(50)
);
INSERT INTO customer (customerid, customername, contactname, address, city, postalcode, country) values(1, "Alfreds Futterkiste", "Maria Anders", "Obere Str. 57", "Berlin", "12209", "Germany");
INSERT INTO customer (customerid, customername, contactname, address, city, postalcode, country) values(2, "Ana Trujillo Emparedados y helados", "Ana Trujillo", "Avda. de la Constitución 2222", "México D.F.", "05023", "Mexico");
INSERT INTO customer (customerid, customername, contactname, address, city, postalcode, country) values(3, "Antonio Moreno Taquería", "Antonio Moreno", "Mataderos 2312", "México D.F.", "05023", "Mexico");
INSERT INTO customer (customerid, customername, contactname, address, city, postalcode, country) values(4, "Around the Horn", "Thomas Hardy", "120 Hanover Sq.", "London", "WA1 1DP", "UK");
INSERT INTO customer (customerid, customername, contactname, address, city, postalcode, country) values(5, "Berglunds snabbköp", "Christina Berglund", "Berguvsvägen 8", "Luleå", "S-958 22", "Sweden");
select * from customer;
-- SELECT Example Without DISTINCT
SELECT country FROM customer;
-- with distinct
SELECT COUNT(DISTINCT country) FROM customer;

-- The MySQL WHERE Clause
--  selects all customers from "Mexico":
select * from customer where country= 'Mexico';
select * from customer where customerid = 1;