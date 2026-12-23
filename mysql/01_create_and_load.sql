-- MySQL, step 1: make the database and load the raw files.
-- Run from the project folder:
--   mysql --local-infile=1 -u root -p < mysql/01_create_and_load.sql
-- If loading is blocked, run this once as admin: SET GLOBAL local_infile = 1;
CREATE DATABASE IF NOT EXISTS inventory_demo;
USE inventory_demo;

CREATE TABLE inventory_raw (
    order_id     varchar(20),
    order_date   varchar(20),
    product_id   varchar(20),
    availability varchar(20),
    demand       varchar(20)
);
CREATE TABLE products (
    product_id   int PRIMARY KEY,
    product_name varchar(100),
    category     varchar(50),
    unit_price   decimal(10, 2)
);
CREATE TABLE product_id_map (
    old_product_id int PRIMARY KEY,
    new_product_id int NOT NULL
);

LOAD DATA LOCAL INFILE 'data/inventory_raw.csv' INTO TABLE inventory_raw
FIELDS TERMINATED BY ',' LINES TERMINATED BY '\n' IGNORE 1 LINES;

LOAD DATA LOCAL INFILE 'data/products.csv' INTO TABLE products
FIELDS TERMINATED BY ',' LINES TERMINATED BY '\n' IGNORE 1 LINES;

LOAD DATA LOCAL INFILE 'data/product_id_map.csv' INTO TABLE product_id_map
FIELDS TERMINATED BY ',' LINES TERMINATED BY '\n' IGNORE 1 LINES;
