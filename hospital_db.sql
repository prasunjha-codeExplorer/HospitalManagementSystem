CREATE DATABASE Hospital;
use Hospital;

CREATE TABLE doctor (
D_ID INT PRIMARY KEY,
NAME VARCHAR(50),
AGE INT CHECK (AGE >=25),
DEPT VARCHAR(50)
);

CREATE TABLE patient (
P_ID INT PRIMARY KEY,
NAME VARCHAR(50),
AGE INT,
doct_id INT,
FOREIGN KEY (doct_id) references doctor(D_ID)
);

SHOW CREATE TABLE patient;
ALTER TABLE patient DROP FOREIGN KEY patient_ibfk_1;
ALTER TABLE patient ADD FOREIGN KEY (doct_id) references doctor(D_ID) on delete cascade;

CREATE TABLE Appointment (
A_ID INT PRIMARY KEY,
patient_id  INT,
doctor_id INT,
appointment_date DATETIME,
FOREIGN KEY (patient_id) references patient(P_ID),
FOREIGN KEY (doctor_id) references doctor(D_ID)
);

SHOW CREATE TABLE Appointment;
ALTER TABLE Appointment DROP FOREIGN KEY Appointment_ibfk_1;
ALTER TABLE Appointment ADD FOREIGN KEY (patient_id) references patient(P_ID) ON DELETE CASCADE;

ALTER TABLE Appointment DROP FOREIGN KEY Appointment_ibfk_2;
ALTER TABLE Appointment ADD FOREIGN KEY (doctor_id) references doctor(D_ID) ON DELETE CASCADE;

