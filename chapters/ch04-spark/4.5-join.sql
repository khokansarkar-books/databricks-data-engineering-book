-- Databricks for Data Engineers | Section 4.5 Essential Transformations, in PySpark and SQL | Join

SELECT s.city, s.region, d.*
FROM daily_sales d
LEFT JOIN stores s USING (store_id);
