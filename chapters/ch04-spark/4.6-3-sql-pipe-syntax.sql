-- Databricks for Data Engineers | Section 4.6 Spark 4 Features Worth Knowing | 3. SQL pipe syntax

FROM orders
|> WHERE op = 'INSERT' AND quantity > 0
|> EXTEND quantity * unit_price AS order_value
|> AGGREGATE sum(order_value) AS revenue GROUP BY store_id
|> ORDER BY revenue DESC;
