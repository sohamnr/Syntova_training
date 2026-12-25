CREATE database veggies;
USE veggies;
CREATE table vegetable(
vegname varchar(50),
vegcolor varchar(50),
fiberamt int,
nutrients int
);
select *from vegetable;

INSERT INTO vegetable (vegname, vegcolor, fiberamt, nutrients) values ("spianch", "green", 30, 20);
INSERT INTO vegetable (vegname, vegcolor, fiberamt, nutrients) values ("carrot","orange",22 , 12);
INSERT INTO vegetable (vegname, vegcolor, fiberamt, nutrients) values ("tomatoes", "red", 35, 45);