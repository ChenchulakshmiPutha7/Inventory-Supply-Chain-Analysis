
/* =============================================
 BASIC QUERIES: SELECT, INSERT, UPDATE, DELETE
================================================ */

-- 1. List all products
SELECT * FROM products;

-- 2. List warehouses located in 'North'
SELECT * FROM warehouses
WHERE location = 'North';

-- 3. Find inventory with stock less than reorder level
SELECT i.inventory_id, p.product_name, i.stock_quantity, i.reorder_level
FROM inventory i
JOIN products p ON i.product_id = p.product_id
WHERE i.stock_quantity < i.reorder_level;

-- 4. Insert a new product
INSERT INTO products (product_id, product_name, category, unit_price)
VALUES (31, 'Product 31', 'Electronics', 250);

-- 5. Update warehouse location
UPDATE warehouses
SET location = 'East'
WHERE warehouse_id = 2;

-- 6. Delete a shipment record
DELETE FROM shipments
WHERE shipment_id = 5;


/* =============================================
 INTERMEDIATE QUERIES: JOINs, GROUP BY, Aggregations
================================================ */

-- 7. Total stock quantity per warehouse
SELECT w.warehouse_name, SUM(i.stock_quantity) AS total_stock
FROM inventory i
JOIN warehouses w ON i.warehouse_id = w.warehouse_id
GROUP BY w.warehouse_name;

-- 8. Total purchase orders per supplier
SELECT s.supplier_name, COUNT(po.po_id) AS total_orders
FROM purchase_orders po
JOIN suppliers s ON po.supplier_id = s.supplier_id
GROUP BY s.supplier_name;

-- 9. Average unit price per category
SELECT category, AVG(unit_price) AS avg_price
FROM products
GROUP BY category;

-- 10. Products never sold
SELECT p.product_id, p.product_name
FROM products p
LEFT JOIN sales_orders so ON p.product_id = so.product_id
WHERE so.so_id IS NULL;


/* =============================================
 SUBQUERIES & CTEs
================================================ */

-- 11. Products with stock below average
SELECT product_id, stock_quantity
FROM inventory
WHERE stock_quantity < (SELECT AVG(stock_quantity) FROM inventory);

-- 12. Top 5 products by demand using CTE
WITH demand AS (
    SELECT product_id, SUM(quantity) AS total_quantity
    FROM sales_orders
    GROUP BY product_id
)
SELECT * FROM demand
ORDER BY total_quantity DESC
LIMIT 5;

-- 13. Suppliers with late deliveries (subquery)
SELECT supplier_id, supplier_name
FROM suppliers
WHERE supplier_id IN (
    SELECT supplier_id
    FROM purchase_orders
    WHERE actual_delivery > expected_delivery
);


/* =============================================
 WINDOW FUNCTIONS & RANKING
================================================ */

-- 14. Rank warehouses by shipped orders
SELECT warehouse_id, SUM(quantity) AS total_shipped,
       RANK() OVER (ORDER BY SUM(quantity) DESC) AS rank_no
FROM sales_orders
GROUP BY warehouse_id;

-- 15. Cumulative stock by warehouse
SELECT warehouse_id, stock_quantity,
       SUM(stock_quantity) OVER (PARTITION BY warehouse_id ORDER BY inventory_id) AS cumulative_stock
FROM inventory;

-- 16. Dense rank for most demanded products
SELECT product_id, SUM(quantity) AS total_demand,
       DENSE_RANK() OVER (ORDER BY SUM(quantity) DESC) AS rank
FROM sales_orders
GROUP BY product_id;


/* =============================================
 ADVANCED ANALYTICS & KPIs
================================================ */

-- 17. Warehouse utilization percentage
SELECT w.warehouse_name,
       SUM(so.quantity)::DECIMAL / (SELECT SUM(stock_quantity) FROM inventory) * 100 AS utilization_percentage
FROM warehouses w
JOIN sales_orders so ON w.warehouse_id = so.warehouse_id
GROUP BY w.warehouse_name;

-- 18. Delayed shipments percentage
SELECT COUNT(*) FILTER (WHERE status='Delayed') * 100.0 / COUNT(*) AS delayed_percentage
FROM shipments;

-- 19. Supplier on-time delivery rate
SELECT s.supplier_name,
       COUNT(po_id) FILTER (WHERE actual_delivery <= expected_delivery) * 100.0 / COUNT(*) AS on_time_percentage
FROM purchase_orders
JOIN suppliers s ON s.supplier_id = purchase_orders.supplier_id
GROUP BY s.supplier_name;


/* =============================================
 VIEWS, FUNCTIONS, TRIGGERS
================================================ */

-- 20. Create view: low stock products
CREATE OR REPLACE VIEW low_stock_products AS
SELECT p.product_name, i.stock_quantity, i.reorder_level
FROM inventory i
JOIN products p ON i.product_id = p.product_id
WHERE i.stock_quantity < i.reorder_level;

-- 21. Call view
SELECT * FROM low_stock_products;

-- 22. Function: supplier delay days
CREATE OR REPLACE FUNCTION supplier_delay_days(supplier INT)
RETURNS TABLE (po_id INT, delay_days INT) AS $$
BEGIN
    RETURN QUERY
    SELECT po_id, (actual_delivery - expected_delivery)
    FROM purchase_orders
    WHERE supplier_id = supplier
      AND actual_delivery IS NOT NULL;
END;
$$ LANGUAGE plpgsql;

-- 23. Call function
SELECT * FROM supplier_delay_days(3);


/* =============================================
 TRANSACTIONS & CONDITIONAL LOGIC
================================================ */

-- 24. Reduce inventory after a sales order using transaction
BEGIN;

UPDATE inventory
SET stock_quantity = stock_quantity - 5
WHERE product_id = 1
  AND warehouse_id = 1
  AND stock_quantity >= 5;

COMMIT;

-- 25. Conditional query using CASE
SELECT product_id, stock_quantity,
       CASE
           WHEN stock_quantity < reorder_level THEN 'Reorder Needed'
           ELSE 'Stock OK'
       END AS status
FROM inventory;


/* =============================================
 COMPLEX ANALYTICS (AGG + RANK + JOIN)
================================================ */

-- 26. Top 3 suppliers by average delivery delay
SELECT supplier_id, AVG(actual_delivery - expected_delivery) AS avg_delay
FROM purchase_orders
WHERE actual_delivery IS NOT NULL
GROUP BY supplier_id
ORDER BY avg_delay DESC
LIMIT 3;

-- 27. Most demanded product per warehouse
SELECT warehouse_id, product_id, SUM(quantity) AS total_quantity,
       RANK() OVER (PARTITION BY warehouse_id ORDER BY SUM(quantity) DESC) AS rank_no
FROM sales_orders
GROUP BY warehouse_id, product_id;


/* =============================================
 REND ANALYSIS
================================================ */

-- 28. Monthly sales trend
SELECT TO_CHAR(order_date,'YYYY-MM') AS month, SUM(quantity) AS total_sales
FROM sales_orders
GROUP BY month
ORDER BY month;

-- 29. Average stock per category
SELECT p.category, AVG(i.stock_quantity) AS avg_stock
FROM inventory i
JOIN products p ON i.product_id = p.product_id
GROUP BY p.category;

--  END OF FULL QUERY FILE
