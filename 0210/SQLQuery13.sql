CREATE DATABASE LibraryDB;
USE LibraryDB;

CREATE TABLE Books (
    BookID INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(200),
    Author NVARCHAR(100),
    Publisher NVARCHAR(100)
);

CREATE TABLE Readers (
    ReaderID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50)
);

CREATE TABLE Loans (
    LoanID INT IDENTITY(1,1) PRIMARY KEY,
    BookID INT FOREIGN KEY REFERENCES Books(BookID),
    ReaderID INT FOREIGN KEY REFERENCES Readers(ReaderID),
    LoanDate DATE,
    ReturnDate DATE
);

INSERT INTO Books (Title, Author, Publisher) VALUES
('Война и мир', 'Лев Толстой', 'Эксмо'),
('Мастер и Маргарита', 'Михаил Булгаков', 'Эксмо');

INSERT INTO Readers (FirstName, LastName) VALUES
('Мария', 'Кузнецова'),
('Петр', 'Волков');

INSERT INTO Loans (BookID, ReaderID, LoanDate, ReturnDate) VALUES
(1, 1, '2025-09-01', '2025-09-21'),
(2, 2, '2025-09-05', '2025-09-25');
