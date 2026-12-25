-- Databricks for Data Engineers | Section 7.3 Beyond Tables | Views for safe exposure

CREATE VIEW dev.gold.v_orders_public AS
SELECT order_id, store_id, product_id, quantity, status, order_ts
FROM dev.silver.orders;              -- no customer_id
