CREATE DATABASE RestaurantDB;
USE RestaurantDB;

CREATE TABLE Dishes (
    DishID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100),
    Ingredients NVARCHAR(250),
    Price DECIMAL(10,2)
);

CREATE TABLE Guests (
    GuestID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Phone NVARCHAR(20)
);

CREATE TABLE Waiters (
    WaiterID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    GuestID INT FOREIGN KEY REFERENCES Guests(GuestID),
    WaiterID INT FOREIGN KEY REFERENCES Waiters(WaiterID),
    OrderDate DATE,
    Total DECIMAL(10,2)
);

CREATE TABLE Order_Dishes (
    OrderID INT FOREIGN KEY REFERENCES Orders(OrderID),
    DishID INT FOREIGN KEY REFERENCES Dishes(DishID),
    Quantity INT,
    PRIMARY KEY(OrderID, DishID)
);

INSERT INTO Dishes (Name, Ingredients, Price) VALUES
('Салат Цезарь', 'Листья салата, сыр, курица, соус', 350.00),
('Паста Карбонара', 'Паста, бекон, сливки, сыр', 450.00),
('Тирамису', 'Маскарпоне, кофе, бисквит', 300.00);

INSERT INTO Guests (FirstName, LastName, Phone) VALUES
('Марина', 'Козлова', '+79005556677'),
('Владимир', 'Соколов', '+79009998877');

INSERT INTO Waiters (FirstName, LastName) VALUES
('Александр', 'Климов'),
('Екатерина', 'Иванова');

INSERT INTO Orders (GuestID, WaiterID, OrderDate, Total) VALUES
(1, 1, '2025-09-25', 800.00),
(2, 2, '2025-09-26', 300.00);

INSERT INTO Order_Dishes (OrderID, DishID, Quantity) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 3, 1);
