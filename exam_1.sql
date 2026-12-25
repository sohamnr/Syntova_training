-- EXAM 1
create database HospitalDB1;
use HospitalDB1;

create table patientrecords(
patient_id int,
patient_name varchar (50),
age int,
gender varchar (10),
department varchar (20),
doctor_name varchar (50),
city varchar (20),
admission_date date,
bill_amount int,
payment_mode varchar(10),
insurance_status varchar (5),
status varchar(10)
);

insert into patientrecords values
(1, 'Rahul Sharma', 25, 'Male', 'Cardiology', 'Dr. Amit Patil', 'Mumbai', '2026-01-10', 45000, 'Online', 'Yes', 'Discharged'),

(2, 'Priya Desai', 32, 'Female', 'Neurology', 'Dr. Neha Shah', 'Pune', '2026-01-15', 60000, 'Cash', 'No', 'Admitted'),

(3, 'Amit Kulkarni', 45, 'Male', 'Orthopedic', 'Dr. Raj Mehta', 'Nashik', '2026-02-05', 35000, 'Card', 'Yes', 'Discharged'),

(4, 'Sneha Joshi', 28, 'Female', 'Gynecology', 'Dr. Pooja Rao', 'Thane', '2026-02-12', 25000, 'UPI', 'No', 'Admitted'),

(5, 'Vikram Patil', 55, 'Male', 'General', 'Dr. Sanjay More', 'Kolhapur', '2026-02-20', 80000, 'Online', 'Yes', 'Admitted');

select * from patientrecords;

-- Q1
-- a
select * from patientrecords;
-- b
select patient_name, department, city from patientrecords;
-- c
select * from patientrecords where city = 'pune';
-- d
select patient_name, age from patientrecords where age > 50;
-- e
select patient_name, bill_amount from patientrecords where status = 'Discharged';

-- Q2
-- a 
select * from patientrecords where age >= 30 and age <=60;
-- b
select * from patientrecords where department = 'Cardiology' or department = 'Neurology';
-- c
select * from patientrecords where age > 40 and bill_amount > 50000;
-- d
select * from patientrecords where not status = 'Admitted';
-- e 
select * from patientrecords where patient_name like 'A%';

-- Q3
-- a
select distinct department from patientrecords;
-- b 
select distinct city from patientrecords where status = 'Discharged';
-- c
select patient_name, department, bill_amount from patientrecords order by bill_amount DESC;
-- d
select * from patientrecords order by bill_amount DESC;

-- Q4
-- a
select count(*) from patientrecords;
-- b 
select sum(bill_amount) as total_amount from patientrecords;
-- c
select avg(bill_amount) as avg_bill from patientrecords;
-- d
select min(bill_amount) as min_bill from patientrecords;
-- e
select max(bill_amount) as min_bill from patientrecords;

-- Q5
-- a
select department, count(*) from patientrecords group by department;
-- b 
select city, sum(bill_amount) as total_amt from patientrecords where status = 'Discharged' group by city;
-- c
select department, avg(bill_amount) as avg_amt from patientrecords group by department having avg(bill_amount) > 60000;

-- Q6 
-- a
select patient_name, bill_amount,  
case when bill_amount > 100000 then 'High'
    when bill_amount > 	50000 then 'Medium'
    else 'Low'
    end as 'Bill_category' from patientrecords;
    
-- b
select patient_name, age,
case when age > 60 then 'senior'
     when age > 18 and age < 59 then 'Adult'
     else 'Minor'
     end as age_category from patientrecords;
     
-- Q7
-- a
update patientrecords set payment_mode = 'Card' where patient_id = 2;
-- b
delete from patientrecords where patient_id = 1;