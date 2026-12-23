/* SQL Server, step 1: make the database and load the raw files.
   Raw columns are all text. A strange value then can't stop the load.
   Change C:\inventory-analysis-powerbi\data\ to your own folder.      */
CREATE DATABASE InventoryDemo;
GO
USE InventoryDemo;
GO
CREATE TABLE dbo.inventory_raw (
    order_id     nvarchar(20),
    order_date   nvarchar(20),
    product_id   nvarchar(20),
    availability nvarchar(20),
    demand       nvarchar(20)
);
CREATE TABLE dbo.products (
    product_id   int PRIMARY KEY,
    product_name nvarchar(100),
    category     nvarchar(50),
    unit_price   decimal(10, 2)
);
CREATE TABLE dbo.product_id_map (
    old_product_id int PRIMARY KEY,
    new_product_id int NOT NULL
);
GO
BULK INSERT dbo.inventory_raw
FROM 'C:\inventory-analysis-powerbi\data\inventory_raw.csv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', CODEPAGE = '65001');

BULK INSERT dbo.products
FROM 'C:\inventory-analysis-powerbi\data\products.csv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', CODEPAGE = '65001');

BULK INSERT dbo.product_id_map
FROM 'C:\inventory-analysis-powerbi\data\product_id_map.csv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', CODEPAGE = '65001');
