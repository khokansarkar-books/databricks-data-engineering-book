-- Databricks for Data Engineers | Section 5.6 Time Travel, History and Restore | Query an old version

-- Orders whose status changed between versions 3 and 4
SELECT order_id, status FROM dev.silver.orders VERSION AS OF 4
EXCEPT
SELECT order_id, status FROM dev.silver.orders VERSION AS OF 3;
