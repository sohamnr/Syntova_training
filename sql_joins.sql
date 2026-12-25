create database Hospitaldb;
use Hospitaldb;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100)
);
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100),
    department_id INT,
    salary DECIMAL(10,2)
);
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(100)
);
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(30)
);
CREATE TABLE Bills (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    bill_amount DECIMAL(10,2),
    payment_status VARCHAR(30)
);
select * from Departments;
select * from Doctors;
select * from Patients;
select * from Appointments;
select * from Bills;

INSERT INTO Departments VALUES
(1, 'Cardiology', 'First Floor'),
(2, 'Neurology', 'Second Floor'),
(3, 'Orthopedics', 'Third Floor'),
(4, 'Dermatology', 'Ground Floor'),
(5, 'Pediatrics', 'Fourth Floor');

INSERT INTO Doctors VALUES
(101, 'Dr. Amit Sharma', 'Cardiologist', 1, 120000),
(102, 'Dr. Priya Patil', 'Neurologist', 2, 110000),
(103, 'Dr. Rahul Desai', 'Orthopedic', 3, 100000),
(104, 'Dr. Sneha Joshi', 'Cardiologist', 1, 125000),
(105, 'Dr. Kiran Shah', 'Dermatologist', 4, 90000),
(106, 'Dr. Neha Kulkarni', 'Pediatrician', 5, 95000);

INSERT INTO Patients VALUES
(201, 'Rahul More', 35, 'Male', 'Kolhapur'),
(202, 'Sneha Patil', 28, 'Female', 'Sangli'),
(203, 'Amit Jadhav', 45, 'Male', 'Pune'),
(204, 'Priya Shah', 32, 'Female', 'Mumbai'),
(205, 'Vijay Pawar', 60, 'Male', 'Kolhapur'),
(206, 'Anjali Desai', 25, 'Female', 'Satara'),
(207, 'Rohan Kulkarni', 40, 'Male', 'Pune');

INSERT INTO Appointments VALUES
(301, 201, 101, '2026-12-01', 'Completed'),
(302, 202, 102, '2026-12-02', 'Completed'),
(303, 203, 103, '2026-12-03', 'Pending'),
(304, 204, 104, '2026-12-04', 'Completed'),
(305, 205, 101, '2026-12-05', 'Cancelled'),
(306, 206, 105, '2026-12-06', 'Completed'),
(307, 201, 102, '2026-12-07', 'Completed');

INSERT INTO Bills VALUES
(401, 201, 5000, 'Paid'),
(402, 202, 3500, 'Pending'),
(403, 203, 8000, 'Paid'),
(404, 204, 6500, 'Pending'),
(405, 205, 10000, 'Paid'),
(406, 206, 2500, 'Paid');

-- A. INNER JOIN
--  1: Display doctor names and their department names.
select Doctors.doctor_name, Departments.department_name from Doctors inner join Departments on Doctors.department_id = Departments.department_id;

--  2: Display patient names and doctor names.
select Patients.patient_name, Doctors.doctor_name from Appointments inner join Patients on Appointments.patient_id = Patients.patient_id
INNER JOIN Doctors ON Appointments.doctor_id = Doctors.doctor_id;

-- B. LEFT JOIN
-- 3: Display all patients and their appointment details.
select Patients.patient_name, Appointments.appointment_date, Appointments.status from Patients left join Appointments on Patients.patient_id = Appointments.patient_id;

-- C. RIGHT JOIN
-- 4: Display all departments and their doctors.
SELECT Doctors.doctor_name, Departments.department_name FROM Doctors RIGHT JOIN Departments ON Doctors.department_id = Departments.department_id;
