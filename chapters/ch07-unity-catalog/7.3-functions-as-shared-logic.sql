-- Databricks for Data Engineers | Section 7.3 Beyond Tables | Functions as shared logic

CREATE FUNCTION dev.silver.order_value(quantity INT, unit_price DOUBLE)
RETURNS DOUBLE
RETURN round(quantity * unit_price, 2);

SELECT order_id, dev.silver.order_value(quantity, unit_price) AS value
FROM dev.silver.orders;
