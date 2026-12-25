CREATE database Employee;
USE Employee;

CREATE table EmpInformation (
id int,
name varchar(255),
salary int,
department varchar(50),
position varchar(100)
);

select * from EmpInformation;

INSERT INTO EmpInformation( id, name, salary, department, position ) values(1, "soham", 20000, "IT", "Fresher");
INSERT INTO EmpInformation( id, name, salary, department, position ) values(2, "rohan", 17500, "finance", "associate");
INSERT INTO EmpInformation( id, name, salary, department, position ) values(3, "aditya" , 15000, "data analyst", "associate");
INSERT INTO EmpInformation( id, name, salary, department, position ) values(4, "pawan", 25000, "software developer", "senior");
INSERT INTO EmpInformation( id, name, salary, department, position ) values(5, "ramesh", 50000, "HR", "Manager");
