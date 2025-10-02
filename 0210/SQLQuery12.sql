CREATE DATABASE MusicSchoolDB;
USE MusicSchoolDB;

CREATE TABLE Students (
    StudentID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50)
);

CREATE TABLE Teachers (
    TeacherID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Qualification NVARCHAR(100)
);

CREATE TABLE Instruments (
    InstrumentID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50)
);

CREATE TABLE Classes (
    ClassID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT FOREIGN KEY REFERENCES Students(StudentID),
    TeacherID INT FOREIGN KEY REFERENCES Teachers(TeacherID),
    InstrumentID INT FOREIGN KEY REFERENCES Instruments(InstrumentID),
    Schedule NVARCHAR(100)
);

INSERT INTO Students (FirstName, LastName) VALUES
('Александра', 'Федорова'),
('Денис', 'Крылов');

INSERT INTO Teachers (FirstName, LastName, Qualification) VALUES
('Татьяна', 'Соколова', 'Высшая категория'),
('Владимир', 'Новиков', 'Первая категория');

INSERT INTO Instruments (Name) VALUES
('Фортепиано'),
('Гитара');

INSERT INTO Classes (StudentID, TeacherID, InstrumentID, Schedule) VALUES
(1, 1, 1, 'Понедельник 16:00'),
(2, 2, 2, 'Среда 18:00');
