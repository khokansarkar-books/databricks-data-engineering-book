-- Databricks for Data Engineers | Section 5.7 Change Data Feed

ALTER TABLE dev.silver.orders SET TBLPROPERTIES (delta.enableChangeDataFeed = true);
