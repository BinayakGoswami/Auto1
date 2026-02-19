-- Create Database Script for dbt Testing
-- This script creates a test database with sample tables

-- Create database (Note: In dbt Cloud, database creation depends on your warehouse)
-- For Snowflake:
CREATE DATABASE IF NOT EXISTS TEST_DB;

-- Use the database
USE DATABASE TEST_DB;

-- Create schema
CREATE SCHEMA IF NOT EXISTS TEST_SCHEMA;

USE SCHEMA TEST_SCHEMA;

-- Create sample tables
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10, 2),
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    category VARCHAR(100),
    price DECIMAL(10, 2),
    stock_quantity INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES
(1, 'John', 'Doe', 'john.doe@email.com'),
(2, 'Jane', 'Smith', 'jane.smith@email.com'),
(3, 'Bob', 'Johnson', 'bob.johnson@email.com'),
(4, 'Alice', 'Williams', 'alice.williams@email.com'),
(5, 'Charlie', 'Brown', 'charlie.brown@email.com');

INSERT INTO products (product_id, product_name, category, price, stock_quantity) VALUES
(101, 'Laptop', 'Electronics', 999.99, 50),
(102, 'Smartphone', 'Electronics', 699.99, 100),
(103, 'Headphones', 'Electronics', 149.99, 200),
(104, 'Desk Chair', 'Furniture', 299.99, 30),
(105, 'Monitor', 'Electronics', 399.99, 75);

INSERT INTO orders (order_id, customer_id, order_date, total_amount, status) VALUES
(1001, 1, '2024-01-15', 999.99, 'completed'),
(1002, 2, '2024-01-16', 849.98, 'completed'),
(1003, 3, '2024-01-17', 149.99, 'shipped'),
(1004, 1, '2024-01-18', 699.99, 'processing'),
(1005, 4, '2024-01-19', 299.99, 'completed');