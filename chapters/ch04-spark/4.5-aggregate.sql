-- Databricks for Data Engineers | Section 4.5 Essential Transformations, in PySpark and SQL | Aggregate

SELECT to_date(event_ts) AS order_date, store_id,
       count(*) AS orders,
       round(sum(quantity * unit_price), 2) AS revenue
FROM orders
WHERE op = 'INSERT' AND quantity > 0
GROUP BY ALL;
