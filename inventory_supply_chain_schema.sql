CREATE DATABASE inventory_supply_chain_db;
USE inventory_supply_chain_db;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price NUMERIC(10,2)
);

CREATE TABLE warehouses (
    warehouse_id INT PRIMARY KEY,
    warehouse_name VARCHAR(100),
    location VARCHAR(50)
);

CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    warehouse_id INT REFERENCES warehouses(warehouse_id),
    stock_quantity INT,
    reorder_level INT
);

CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100),
    country VARCHAR(50)
);

CREATE TABLE purchase_orders (
    po_id INT PRIMARY KEY,
    supplier_id INT REFERENCES suppliers(supplier_id),
    product_id INT REFERENCES products(product_id),
    order_date DATE,
    quantity INT,
    expected_delivery DATE,
    actual_delivery DATE
);

CREATE TABLE sales_orders (
    so_id INT PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    order_date DATE,
    quantity INT,
    warehouse_id INT REFERENCES warehouses(warehouse_id)
);

CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY,
    so_id INT REFERENCES sales_orders(so_id),
    shipped_date DATE,
    delivery_date DATE,
    status VARCHAR(20)
);
