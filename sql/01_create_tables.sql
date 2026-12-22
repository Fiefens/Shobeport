-- Creates the ShobePort database and its tables.
-- WARNING: re-running this deletes the ShobePort tables and their data.

IF DB_ID('ShobePort') IS NULL
    CREATE DATABASE ShobePort;
GO

USE ShobePort;
GO

-- Child tables first, so foreign keys don't block the drops
DROP TABLE IF EXISTS MedicalRecords;
DROP TABLE IF EXISTS Litters;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Dogs;
GO

CREATE TABLE Dogs (
    DogID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    BirthDate DATE,
    Sex CHAR(1) CHECK (Sex IN ('M', 'F')),
    Color VARCHAR(30),
    MotherID INT,
    FatherID INT,
    FOREIGN KEY (MotherID) REFERENCES Dogs(DogID),
    FOREIGN KEY (FatherID) REFERENCES Dogs(DogID)
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    PhoneNumber VARCHAR(15),
    Email VARCHAR(100),
    WaitlistStatus VARCHAR(20)
);

CREATE TABLE Litters (
    LitterID INT PRIMARY KEY,
    SireID INT,
    DamID INT,
    BirthDate DATE,
    TotalPuppies INT,
    Status VARCHAR(20),
    FOREIGN KEY (SireID) REFERENCES Dogs(DogID),
    FOREIGN KEY (DamID) REFERENCES Dogs(DogID)
);

CREATE TABLE MedicalRecords (
    RecordID INT PRIMARY KEY,
    DogID INT NOT NULL,
    VisitDate DATE NOT NULL,
    CompletedTreatments VARCHAR(200),
    Weight DECIMAL(5, 2),
    Notes VARCHAR(MAX),
    FOREIGN KEY (DogID) REFERENCES Dogs(DogID)
);
GO
