-- Databricks for Data Engineers | Section 7.4 Discovery: Comments, Tags and Catalog Explorer | Comment everything

COMMENT ON TABLE dev.silver.orders IS 'Current state of every ShopSphere order, one row per order';
ALTER TABLE dev.silver.orders ALTER COLUMN status COMMENT 'PLACED, SHIPPED or CANCELLED';
