-- Databricks for Data Engineers | Appendix C: Delta Lake and Table Commands | Change data feed and cloning

ALTER TABLE silver.orders SET TBLPROPERTIES (delta.enableChangeDataFeed = true);

SELECT * FROM table_changes('silver.orders', 100);          -- changes since version 100

CREATE TABLE dev.silver.orders_copy SHALLOW CLONE prod.silver.orders;   -- metadata only, for testing
CREATE TABLE backup.silver.orders DEEP CLONE prod.silver.orders;        -- full independent copy
