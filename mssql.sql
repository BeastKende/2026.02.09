-- 1. ADATBÁZIS LÉTREHOZÁSA (Ha nem létezik)
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'LoginDemoDB')
BEGIN
    CREATE DATABASE LoginDemoDB;
END
GO

-- 2. HASZNÁLATBA VÉTEL
USE LoginDemoDB;
GO

-- 3. ELŐZŐ TÁBLÁK TÖRLÉSE (Tiszta lappal indulunk)
IF OBJECT_ID('Users', 'U') IS NOT NULL DROP TABLE Users;
IF OBJECT_ID('Roles', 'U') IS NOT NULL DROP TABLE Roles;
GO

-- 4. ROLES TÁBLA
CREATE TABLE Roles (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL UNIQUE,
    Description NVARCHAR(100)
);
GO

-- 5. USERS TÁBLA (PLAINTEXT jelszóval)
CREATE TABLE Users (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(50) NOT NULL UNIQUE,
    Password NVARCHAR(50) NOT NULL, 
    RoleId INT NOT NULL,
    FOREIGN KEY (RoleId) REFERENCES Roles(Id)
);
GO

-- 6. ADATOK BESZÚRÁSA
INSERT INTO Roles (Name, Description) VALUES 
('admin', 'Adminisztrátor'),
('user', 'Normál felhasználó');

INSERT INTO Users (Username, Password, RoleId) VALUES 
('admin', 'admin', 1), 
('janos', '1234', 2); 
GO

-- 7. ELLENŐRZÉS
SELECT * FROM Users;
