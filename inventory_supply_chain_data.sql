-- Products
INSERT INTO products
SELECT id, 'Product ' || id,
       CASE WHEN id % 3 = 0 THEN 'Electronics'
            WHEN id % 3 = 1 THEN 'Grocery'
            ELSE 'Clothing' END,
       50 + (id * 5)
FROM generate_series(1,30) id;

-- Warehouses
INSERT INTO warehouses
SELECT id, 'Warehouse ' || id,
       CASE WHEN id % 2 = 0 THEN 'North' ELSE 'South' END
FROM generate_series(1,10) id;

-- Inventory
INSERT INTO inventory
SELECT id, id, (id % 10) + 1, 20 + (id * 3), 30
FROM generate_series(1,30) id;

-- Suppliers
INSERT INTO suppliers
SELECT id, 'Supplier ' || id,
       CASE WHEN id % 2 = 0 THEN 'China' ELSE 'India' END
FROM generate_series(1,30) id;

-- Purchase Orders
INSERT INTO purchase_orders
SELECT id, (id % 30) + 1, (id % 30) + 1,
       CURRENT_DATE - (id || ' days')::INTERVAL,
       100 + id,
       CURRENT_DATE - (id || ' days')::INTERVAL + INTERVAL '5 days',
       CASE WHEN id % 5 = 0 THEN NULL
            ELSE CURRENT_DATE - (id || ' days')::INTERVAL + INTERVAL '6 days' END
FROM generate_series(1,30) id;

-- Sales Orders
INSERT INTO sales_orders
SELECT id, (id % 30) + 1, CURRENT_DATE - (id || ' days')::INTERVAL,
       5 + id, (id % 10) + 1
FROM generate_series(1,30) id;

-- Shipments
INSERT INTO shipments
SELECT id, id, CURRENT_DATE - (id || ' days')::INTERVAL,
       CASE WHEN id % 4 = 0 THEN NULL
            ELSE CURRENT_DATE - (id || ' days')::INTERVAL + INTERVAL '3 days' END,
       CASE WHEN id % 4 = 0 THEN 'Delayed' ELSE 'Delivered' END
FROM generate_series(1,30) id;
