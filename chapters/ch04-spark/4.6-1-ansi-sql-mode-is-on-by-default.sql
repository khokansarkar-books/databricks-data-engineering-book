-- Databricks for Data Engineers | Section 4.6 Spark 4 Features Worth Knowing | 1. ANSI SQL mode is on by default

SELECT try_cast(quantity_text AS INT)   AS quantity,     -- NULL instead of an error
       try_divide(revenue, orders)      AS avg_order
FROM staging_orders;
