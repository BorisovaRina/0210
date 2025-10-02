CREATE DATABASE ClothingStoreDB;
USE ClothingStoreDB;

CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(100),
    Category NVARCHAR(50),
    Size NVARCHAR(10),
    Price DECIMAL(10,2)
);

CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID),
    OrderDate DATE,
    Total DECIMAL(10,2)
);

CREATE TABLE OrderItems (
    OrderID INT FOREIGN KEY REFERENCES Orders(OrderID),
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    Quantity INT,
    PRIMARY KEY(OrderID, ProductID)
);

INSERT INTO Products (ProductName, Category, Size, Price) VALUES
('Футболка', 'Одежда', 'M', 1200.00),
('Джинсы', 'Одежда', 'L', 2500.00),
('Кроссовки', 'Обувь', '42', 4000.00);

INSERT INTO Customers (FirstName, LastName) VALUES
('Алексей', 'Волков'),
('Елена', 'Никитина');

INSERT INTO Orders (CustomerID, OrderDate, Total) VALUES
(1, '2025-09-20', 3700.00),
(2, '2025-09-21', 1200.00);

INSERT INTO OrderItems (OrderID, ProductID, Quantity) VALUES
(1, 1, 2),
(1, 3, 1),
(2, 1, 1);
