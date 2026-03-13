-- =============================================================
-- SwiftAdmin – Small Business Website + Admin Portal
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
-- Drop tables in dependency order before recreating
-- ---------------------------------------------------------------
IF OBJECT_ID('dbo.OrderItems', 'U') IS NOT NULL  DROP TABLE dbo.OrderItems;
IF OBJECT_ID('dbo.Orders',     'U') IS NOT NULL  DROP TABLE dbo.Orders;
IF OBJECT_ID('dbo.Products',   'U') IS NOT NULL  DROP TABLE dbo.Products;
IF OBJECT_ID('dbo.Categories', 'U') IS NOT NULL  DROP TABLE dbo.Categories;
IF OBJECT_ID('dbo.Admins',     'U') IS NOT NULL  DROP TABLE dbo.Admins;
GO

-- ---------------------------------------------------------------
-- Categories table
-- ---------------------------------------------------------------
CREATE TABLE dbo.Categories (
    CategoryID   INT           IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(100) NOT NULL
);
GO

-- ---------------------------------------------------------------
-- Products table
-- ---------------------------------------------------------------
CREATE TABLE dbo.Products (
    ProductID   INT             IDENTITY(1,1) PRIMARY KEY,
    Name        NVARCHAR(200)   NOT NULL,
    Description NVARCHAR(MAX)   NULL,
    Price       DECIMAL(10, 2)  NOT NULL,
    StockCount  INT             NOT NULL DEFAULT 0,
    ImageURL    NVARCHAR(500)   NULL,
    CategoryID  INT             NULL
        CONSTRAINT FK_Products_Categories FOREIGN KEY REFERENCES dbo.Categories(CategoryID)
);
GO

-- ---------------------------------------------------------------
-- Admins table
-- ---------------------------------------------------------------
CREATE TABLE dbo.Admins (
    AdminID  INT           IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(100) NOT NULL UNIQUE,
    Password NVARCHAR(256) NOT NULL,   -- store SHA-256 hash in production
    Role     NVARCHAR(50)  NOT NULL DEFAULT 'Admin'
);
GO

-- ---------------------------------------------------------------
-- Orders table
-- ---------------------------------------------------------------
CREATE TABLE dbo.Orders (
    OrderID       INT            IDENTITY(1,1) PRIMARY KEY,
    CustomerName  NVARCHAR(200)  NOT NULL,
    CustomerEmail NVARCHAR(200)  NOT NULL,
    OrderDate     DATETIME       NOT NULL DEFAULT GETDATE(),
    TotalAmount   DECIMAL(10, 2) NOT NULL,
    Status        NVARCHAR(50)   NOT NULL DEFAULT 'Pending'
);
GO

-- ---------------------------------------------------------------
-- OrderItems table
-- ---------------------------------------------------------------
CREATE TABLE dbo.OrderItems (
    OrderItemID INT            IDENTITY(1,1) PRIMARY KEY,
    OrderID     INT            NOT NULL
        CONSTRAINT FK_OrderItems_Orders   FOREIGN KEY REFERENCES dbo.Orders(OrderID),
    ProductID   INT            NOT NULL
        CONSTRAINT FK_OrderItems_Products FOREIGN KEY REFERENCES dbo.Products(ProductID),
    Quantity    INT            NOT NULL,
    Price       DECIMAL(10, 2) NOT NULL
);
GO

-- ---------------------------------------------------------------
-- Seed data
-- ---------------------------------------------------------------

INSERT INTO dbo.Categories (CategoryName) VALUES
    ('Hot Beverages'),
    ('Cold Beverages'),
    ('Pastries & Snacks');
GO

-- Default admin: username = admin, password = Admin@123
-- Password is stored as a SHA-256 hex hash.
-- SHA-256("Admin@123") = 0a041b9462caa4a31bac3567e0b6e6fd9100787db2ab433d96f6d178cabfce90
INSERT INTO dbo.Admins (Username, Password, Role)
VALUES (
    'admin',
    '0a041b9462caa4a31bac3567e0b6e6fd9100787db2ab433d96f6d178cabfce90',
    'Admin'
);
GO

INSERT INTO dbo.Products (Name, Description, Price, StockCount, CategoryID) VALUES
    ('Espresso',         'Rich and bold – pure coffee essence in a single shot.',  3.50, 120, 1),
    ('Cappuccino',       'Espresso topped with velvety steamed milk foam.',         4.25,  90, 1),
    ('Green Tea',        'Refreshing Japanese sencha, full of antioxidants.',       2.75, 200, 1),
    ('Blueberry Muffin', 'Freshly baked muffin bursting with plump blueberries.',  2.50,  60, 3),
    ('Croissant',        'Flaky, buttery croissant baked fresh every morning.',     3.00,  45, 3);
GO
