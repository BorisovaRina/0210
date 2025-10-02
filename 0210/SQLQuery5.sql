CREATE DATABASE VetClinicDB;
USE VetClinicDB;

CREATE TABLE Animals (
    AnimalID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50),
    Breed NVARCHAR(50),
    OwnerID INT
);

CREATE TABLE Owners (
    OwnerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Phone NVARCHAR(20)
);

CREATE TABLE Vets (
    VetID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Specialty NVARCHAR(50)
);

CREATE TABLE Visits (
    VisitID INT IDENTITY(1,1) PRIMARY KEY,
    AnimalID INT FOREIGN KEY REFERENCES Animals(AnimalID),
    VetID INT FOREIGN KEY REFERENCES Vets(VetID),
    VisitDate DATE,
    Diagnosis NVARCHAR(250)
);

INSERT INTO Owners (FirstName, LastName, Phone) VALUES
('Андрей', 'Васильев', '+79001112233'),
('Ольга', 'Морозова', '+79004445566');

INSERT INTO Animals (Name, Breed, OwnerID) VALUES
('Барсик', 'Британсий', 1),
('Милка', 'Лабрадор', 2);

INSERT INTO Vets (FirstName, LastName, Specialty) VALUES
('Светлана', 'Иванова', 'Терапевт'),
('Игорь', 'Петров', 'Хирург');

INSERT INTO Visits (AnimalID, VetID, VisitDate, Diagnosis) VALUES
(1, 1, '2025-09-20', 'Легкая простуда'),
(2, 2, '2025-09-21', 'Ушная инфекция');
