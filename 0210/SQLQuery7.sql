CREATE DATABASE MuseumDB;
USE MuseumDB;

CREATE TABLE Exhibits (
    ExhibitID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100),
    YearCreated INT,
    Collection NVARCHAR(100)
);

CREATE TABLE Visitors (
    VisitorID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50)
);

CREATE TABLE Guides (
    GuideID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50)
);

CREATE TABLE Tickets (
    TicketID INT IDENTITY(1,1) PRIMARY KEY,
    VisitorID INT FOREIGN KEY REFERENCES Visitors(VisitorID),
    GuideID INT FOREIGN KEY REFERENCES Guides(GuideID),
    VisitDate DATE,
    Price DECIMAL(10,2)
);

INSERT INTO Exhibits (Name, YearCreated, Collection) VALUES
('Ваза из Китая', 1800, 'Китайская коллекция'),
('Картина Моне', 1875, 'Импрессионизм'),
('Статуя Римского воина', 50, 'Античность');

INSERT INTO Visitors (FirstName, LastName) VALUES
('Ксения', 'Алексеева'),
('Павел', 'Сидоров');

INSERT INTO Guides (FirstName, LastName) VALUES
('Анна', 'Васильева'),
('Илья', 'Карасев');

INSERT INTO Tickets (VisitorID, GuideID, VisitDate, Price) VALUES
(1, 1, '2025-09-20', 500.00),
(2, 2, '2025-09-21', 450.00);
