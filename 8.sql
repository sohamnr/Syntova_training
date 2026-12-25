CREATE database fruits;
USE fruits;
CREATE table fruitinfo(
fruitname varchar(50),
nutrients varchar(50),
watercontain int,
color varchar(50)
);
select * from fruitinfo;

INSERT INTO fruitinfo(fruitname, nutrients, watercontain, color) values ("banana", "fibre", 20, "yellow");
INSERT INTO fruitinfo(fruitname, nutrients, watercontain, color) values ("apple", "VitC", 70, "red");
INSERT INTO fruitinfo(fruitname, nutrients, watercontain, color) values ("orange", "vitB", 15, "orange");
