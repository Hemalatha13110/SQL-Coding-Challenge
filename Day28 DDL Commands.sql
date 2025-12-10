create database CityHospital;
Use CityHospital;
create table patients (
	PatientID int primary key,
    PatientName varchar(50),
    Age int,
    Gender varchar(10),
    Admissiondate date
);
alter table patients
add DoctorAssigned varchar(50);

alter table patients
modify column PatientName varchar(100);

rename table patients to Patients_Info;

truncate table Patients_Info;

drop table Patients_Info;
