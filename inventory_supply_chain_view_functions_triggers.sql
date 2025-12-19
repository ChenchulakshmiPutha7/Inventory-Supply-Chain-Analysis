-- Updated Function with clearer parameter naming
CREATE OR REPLACE FUNCTION get_supplier_delay_metrics(p_supplier_id INT)
RETURNS TABLE (v_po_id INT, v_delay_days INT) AS $$
BEGIN
    RETURN QUERY
    SELECT po_id, (actual_delivery - expected_delivery)
    FROM purchase_orders
    WHERE supplier_id = p_supplier_id
      AND actual_delivery IS NOT NULL;
END;
$$ LANGUAGE plpgsql;

-- Updated Trigger (Adding a safety check for Sales Orders)
-- This ensures that when a sales order is placed, inventory is actually checked.
CREATE OR REPLACE FUNCTION validate_order_stock()
RETURNS TRIGGER AS $$
BEGIN
    IF (SELECT stock_quantity FROM inventory WHERE product_id = NEW.product_id AND warehouse_id = NEW.warehouse_id) < NEW.quantity THEN
        RAISE EXCEPTION 'Insufficient stock for Product ID %', NEW.product_id;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_check_stock_before_sale
BEFORE INSERT ON sales_orders
FOR EACH ROW
EXECUTE FUNCTION validate_order_stock();