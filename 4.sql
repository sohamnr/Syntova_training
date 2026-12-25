CREATE database data;
USE data;
CREATE table datainfo(
quantity int,
result varchar(100),
val int
);
select * from datainfo;

INSERT INTO datainfo(quantity, result, val) values(3, "avg", 2);
INSERT INTO datainfo(quantity, result, val) values(1, "mid", 5);
INSERT INTO datainfo(quantity, result, val) values(7, "satisfactory", 1);
INSERT INTO datainfo(quantity, result, val) values(2, "excellent", 6);
INSERT INTO datainfo(quantity, result, val) values(9, "good", 8);