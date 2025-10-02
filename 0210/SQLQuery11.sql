CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Patients (
    PatientID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    BirthDate DATE
);

CREATE TABLE Doctors (
    DoctorID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Specialty NVARCHAR(50)
);

CREATE TABLE Departments (
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName NVARCHAR(50)
);

CREATE TABLE MedicalRecords (
    RecordID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT FOREIGN KEY REFERENCES Patients(PatientID),
    DoctorID INT FOREIGN KEY REFERENCES Doctors(DoctorID),
    DepartmentID INT FOREIGN KEY REFERENCES Departments(DepartmentID),
    Diagnosis NVARCHAR(250),
    VisitDate DATE
);

INSERT INTO Patients (FirstName, LastName, BirthDate) VALUES
('Игорь', 'Кузнецов', '1980-06-15'),
('Светлана', 'Морозова', '1990-07-20');

INSERT INTO Doctors (FirstName, LastName, Specialty) VALUES
('Оксана', 'Петрова', 'Терапевт'),
('Максим', 'Смирнов', 'Хирург');

INSERT INTO Departments (DepartmentName) VALUES
('Терапевтическое отделение'),
('Хирургическое отделение');

INSERT INTO MedicalRecords (PatientID, DoctorID, DepartmentID, Diagnosis, VisitDate) VALUES
(1, 1, 1, 'Грипп', '2025-09-10'),
(2, 2, 2, 'Перелом руки', '2025-09-11');
