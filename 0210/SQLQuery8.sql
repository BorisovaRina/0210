CREATE DATABASE FitnessClubDB;
USE FitnessClubDB;

CREATE TABLE Clients (
    ClientID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50)
);

CREATE TABLE Memberships (
    MembershipID INT IDENTITY(1,1) PRIMARY KEY,
    ClientID INT FOREIGN KEY REFERENCES Clients(ClientID),
    Type NVARCHAR(50),
    StartDate DATE,
    EndDate DATE
);

CREATE TABLE Trainers (
    TrainerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Specialty NVARCHAR(50)
);

CREATE TABLE Workouts (
    WorkoutID INT IDENTITY(1,1) PRIMARY KEY,
    ClientID INT FOREIGN KEY REFERENCES Clients(ClientID),
    TrainerID INT FOREIGN KEY REFERENCES Trainers(TrainerID),
    Date DATE,
    Description NVARCHAR(250)
);

INSERT INTO Clients (FirstName, LastName) VALUES
('Ирина', 'Козлова'),
('Сергей', 'Морозов');

INSERT INTO Memberships (ClientID, Type, StartDate, EndDate) VALUES
(1, 'Годовой', '2025-01-01', '2025-12-31'),
(2, 'Месячный', '2025-09-01', '2025-09-30');

INSERT INTO Trainers (FirstName, LastName, Specialty) VALUES
('Олег', 'Николаев', 'Силовые тренировки'),
('Людмила', 'Семенова', 'Кардио');

INSERT INTO Workouts (ClientID, TrainerID, Date, Description) VALUES
(1, 1, '2025-09-12', 'Тренировка с весами'),
(2, 2, '2025-09-16', 'Беговая тренировка');
