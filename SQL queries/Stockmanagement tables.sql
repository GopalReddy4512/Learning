
use StockManagement
CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(50) UNIQUE NOT NULL,
    PasswordHash NVARCHAR(256) NOT NULL
);

CREATE TABLE Assets (
    AssetID INT IDENTITY(1,1) PRIMARY KEY,
    AssetName NVARCHAR(100) NOT NULL
);

-- ASSET STOCK (each item)
CREATE TABLE AssetStock (
    StockID INT IDENTITY(1,1) PRIMARY KEY,
    AssetID INT REFERENCES Assets(AssetID),
    SerialNumber NVARCHAR(100),
    AssetCode NVARCHAR(100),
    IsInStock BIT NOT NULL DEFAULT 1 -- 1=stock in, 0=out
);


-- STOCK IN
CREATE TABLE StockIn (
    StockInID INT IDENTITY(1,1) PRIMARY KEY,
    AssetID INT REFERENCES Assets(AssetID),
    Quantity INT,
    Comments NVARCHAR(255),
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- STOCK OUT
CREATE TABLE StockOut (
    StockOutID INT IDENTITY(1,1) PRIMARY KEY,
    AssetID INT REFERENCES Assets(AssetID),
    Quantity INT,
    ServiceCategory NVARCHAR(100),   -- e.g. Services, Scrap, etc
    ServiceDetail NVARCHAR(100),     -- e.g. Under Repair, Lost, etc
    VendorName NVARCHAR(100),
    Phone NVARCHAR(30),
    PointOfContact NVARCHAR(100),
    Comments NVARCHAR(255),
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- STOCK IN DETAIL (per item)
CREATE TABLE StockInDetail (
    DetailID INT IDENTITY(1,1) PRIMARY KEY,
    StockInID INT REFERENCES StockIn(StockInID),
    SerialNumber NVARCHAR(100),
    AssetCode NVARCHAR(100)
);

-- STOCK OUT DETAIL (per item)
CREATE TABLE StockOutDetail (
    DetailID INT IDENTITY(1,1) PRIMARY KEY,
    StockOutID INT REFERENCES StockOut(StockOutID),
    SerialNumber NVARCHAR(100),
    AssetCode NVARCHAR(100)
);

select * from information_schema.tables


exec sp_help assets

exec sp_help assetstock

