-- Databricks for Data Engineers | Section 5.5 Schema Enforcement, Evolution and Type Widening | Changing a column's type: type widening

ALTER TABLE dev.silver.orders SET TBLPROPERTIES ('delta.enableTypeWidening' = 'true');
ALTER TABLE dev.silver.orders ALTER COLUMN quantity TYPE BIGINT;
