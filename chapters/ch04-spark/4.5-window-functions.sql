-- Databricks for Data Engineers | Section 4.5 Essential Transformations, in PySpark and SQL | Window functions

SELECT *
FROM orders
QUALIFY row_number() OVER (PARTITION BY order_id ORDER BY event_ts DESC) = 1;
