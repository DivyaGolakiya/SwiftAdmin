-- =============================================================
-- SwiftAdmin – Small Business Admin Portal
-- SQL Server setup script (.NET Framework 4.8 / Web Forms)
-- =============================================================

-- Create the database (run as a user with CREATE DATABASE rights)
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'SwiftAdmin')
BEGIN
    CREATE DATABASE SwiftAdmin;
END
GO

USE SwiftAdmin;
GO

-- ---------------------------------------------------------------
-- Admins table
-- ---------------------------------------------------------------
IF OBJECT_ID('dbo.Admins', 'U') IS NOT NULL
    DROP TABLE dbo.Admins;
GO

CREATE TABLE dbo.Admins (
    Id       INT           IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(100) NOT NULL UNIQUE,
    Password NVARCHAR(256) NOT NULL   -- store SHA-256 hash in production
);
GO

-- ---------------------------------------------------------------
-- Products table
-- ---------------------------------------------------------------
IF OBJECT_ID('dbo.Products', 'U') IS NOT NULL
    DROP TABLE dbo.Products;
GO

CREATE TABLE dbo.Products (
    Id    INT             IDENTITY(1,1) PRIMARY KEY,
    Name  NVARCHAR(200)   NOT NULL,
    Price DECIMAL(10, 2)  NOT NULL,
    Stock INT             NOT NULL DEFAULT 0
);
GO

-- ---------------------------------------------------------------
-- Seed data
-- ---------------------------------------------------------------

-- Default admin: username = admin, password = Admin@123
-- Password is stored as a SHA-256 hex hash.
-- SHA-256("Admin@123") = 0a041b9462caa4a31bac3567e0b6e6fd9100787db2ab433d96f6d178cabfce90
INSERT INTO dbo.Admins (Username, Password)
VALUES (
    'admin',
    '0a041b9462caa4a31bac3567e0b6e6fd9100787db2ab433d96f6d178cabfce90'
);
GO

INSERT INTO dbo.Products (Name, Price, Stock) VALUES
    ('Espresso',       3.50,  120),
    ('Cappuccino',     4.25,  90),
    ('Green Tea',      2.75,  200),
    ('Blueberry Muffin', 2.50, 60),
    ('Croissant',      3.00,  45);
GO
