CREATE database python;
USE python;
CREATE table snake(
snakeid int,
snakename varchar(50),
snaketype varchar(100)

);
select * from snake;

INSERT INTO snake (snakeid, snakename, snaketype) values (1, "vipor", "venoumous");
INSERT INTO snake (snakeid, snakename, snaketype) values (2, "anaconda", "non venomous");
INSERT INTO snake (snakeid, snakename, snaketype) values (3, "cobra", "venoumous");
