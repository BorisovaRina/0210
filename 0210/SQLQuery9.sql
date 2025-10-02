CREATE DATABASE TaxiDB;
USE TaxiDB;

CREATE TABLE Drivers (
    DriverID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    CarModel NVARCHAR(50),
    CarPlate NVARCHAR(20)
);

CREATE TABLE Clients (
    ClientID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50)
);

CREATE TABLE Rides (
    RideID INT IDENTITY(1,1) PRIMARY KEY,
    DriverID INT FOREIGN KEY REFERENCES Drivers(DriverID),
    ClientID INT FOREIGN KEY REFERENCES Clients(ClientID),
    PickupAddress NVARCHAR(250),
    DropoffAddress NVARCHAR(250),
    RideDate DATE
);

INSERT INTO Drivers (FirstName, LastName, CarModel, CarPlate) VALUES
('Владимир', 'Сидоров', 'Toyota Camry', 'X123YZ77'),
('Наталья', 'Иванова', 'Hyundai Solaris', 'B456AB99');

INSERT INTO Clients (FirstName, LastName) VALUES
('Марина', 'Петрова'),
('Дмитрий', 'Орлов');

INSERT INTO Rides (DriverID, ClientID, PickupAddress, DropoffAddress, RideDate) VALUES
(1, 1, 'Улица Ленина, 10', 'Проспект Мира, 50', '2025-09-15'),
(2, 2, 'Площадь Революции, 5', 'Улица Пушкина, 15', '2025-09-16');
