-- Databricks for Data Engineers | Section 4.5 Essential Transformations, in PySpark and SQL | Select, filter and derive columns

SELECT order_id, customer_id, store_id,
       to_date(event_ts)     AS order_date,
       quantity * unit_price AS order_value
FROM orders
WHERE op = 'INSERT' AND quantity > 0;
