-- Superstore Sales Analysis Using SQL
-- File: 01_create_tables.sql
-- Purpose: Create the raw staging table and normalized analytical tables.

DROP TABLE IF EXISTS superstore_raw;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;

CREATE TABLE superstore_raw (
    row_id        INT,
    order_id      VARCHAR(30),
    order_date    DATE,
    ship_date     DATE,
    ship_mode     VARCHAR(30),
    customer_id   VARCHAR(20),
    customer_name VARCHAR(100),
    segment       VARCHAR(50),
    country       VARCHAR(50),
    city          VARCHAR(100),
    state         VARCHAR(100),
    postal_code   VARCHAR(20),
    region        VARCHAR(50),
    product_id    VARCHAR(30),
    category      VARCHAR(50),
    sub_category  VARCHAR(50),
    product_name  VARCHAR(200),
    sales         DECIMAL(12,2),
    quantity      INT,
    discount      DECIMAL(6,2),
    profit        DECIMAL(12,4)
);

CREATE TABLE customers (
    customer_id   VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    segment       VARCHAR(50) NOT NULL,
    country       VARCHAR(50),
    city          VARCHAR(100),
    state         VARCHAR(100),
    postal_code   VARCHAR(20),
    region        VARCHAR(50)
);

CREATE TABLE products (
    product_id   VARCHAR(30) PRIMARY KEY,
    product_name  VARCHAR(200) NOT NULL,
    category     VARCHAR(50) NOT NULL,
    sub_category VARCHAR(50) NOT NULL
);

CREATE TABLE orders (
    row_id      INT PRIMARY KEY,
    order_id    VARCHAR(30) NOT NULL,
    order_date  DATE NOT NULL,
    ship_date   DATE,
    ship_mode   VARCHAR(30),
    customer_id VARCHAR(20) NOT NULL,
    product_id  VARCHAR(30) NOT NULL,
    sales       DECIMAL(12,2) NOT NULL,
    quantity    INT NOT NULL,
    discount    DECIMAL(6,2),
    profit      DECIMAL(12,4) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Load options:
-- MySQL:
-- LOAD DATA LOCAL INFILE '.../Dataset/Superstore.csv' INTO TABLE superstore_raw
-- FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;
--
-- PostgreSQL:
-- COPY superstore_raw FROM '.../Dataset/Superstore.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',');
--
-- SQL Server:
-- Use BULK INSERT or SSIS to load the CSV into superstore_raw.
