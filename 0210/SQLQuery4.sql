CREATE DATABASE AutoServiceDB;
USE AutoServiceDB;

CREATE TABLE Cars (
    CarID INT IDENTITY(1,1) PRIMARY KEY,
    PlateNumber NVARCHAR(20) NOT NULL,
    Brand NVARCHAR(50),
    Model NVARCHAR(50),
    Year INT
);

CREATE TABLE Clients (
    ClientID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Phone NVARCHAR(20),
    Email NVARCHAR(100)
);

CREATE TABLE Mechanics (
    MechanicID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Specialization NVARCHAR(50)
);

CREATE TABLE Services (
    ServiceID INT IDENTITY(1,1) PRIMARY KEY,
    ServiceName NVARCHAR(100) NOT NULL,
    Price DECIMAL(10,2),
    Description NVARCHAR(250)
);

CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CarID INT FOREIGN KEY REFERENCES Cars(CarID),
    ClientID INT FOREIGN KEY REFERENCES Clients(ClientID),
    MechanicID INT FOREIGN KEY REFERENCES Mechanics(MechanicID),
    ServiceID INT FOREIGN KEY REFERENCES Services(ServiceID),
    OrderDate DATE,
    Status NVARCHAR(20) CHECK (Status IN ('Принят', 'Выполнен', 'В ожидании'))
);

INSERT INTO Cars (PlateNumber, Brand, Model, Year) VALUES
('X123YZ77', 'Toyota', 'Camry', 2018),
('B456AB99', 'Honda', 'Civic', 2020),
('M789CD50', 'Ford', 'Focus', 2017);

INSERT INTO Clients (FirstName, LastName, Phone, Email) VALUES
('Иван', 'Иванов', '+79001234567', 'ivan@mail.com'),
('Мария', 'Петрова', '+79007654321', 'maria@mail.com'),
('Олег', 'Сидоров', '+79003456789', 'oleg@mail.com');

INSERT INTO Mechanics (FirstName, LastName, Specialization) VALUES
('Алексей', 'Кузнецов', 'Двигатели'),
('Елена', 'Смирнова', 'Ходовая'),
('Дмитрий', 'Попов', 'Кузовной ремонт');

INSERT INTO Services (ServiceName, Price, Description) VALUES
('Замена масла', 1500.00, 'Замена моторного масла и фильтра'),
('Диагностика двигателя', 2000.00, 'Полная компьютерная диагностика'),
('Ремонт тормозной системы', 3000.00, 'Ремонт и замена тормозных колодок');

INSERT INTO Orders (CarID, ClientID, MechanicID, ServiceID, OrderDate, Status) VALUES
(1, 1, 1, 1, '2025-09-15', 'Принят'),
(2, 2, 2, 2, '2025-09-16', 'Выполнен'),
(3, 3, 3, 3, '2025-09-17', 'В ожидании');
