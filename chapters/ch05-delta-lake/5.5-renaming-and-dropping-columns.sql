-- Databricks for Data Engineers | Section 5.5 Schema Enforcement, Evolution and Type Widening | Renaming and dropping columns

ALTER TABLE dev.bronze.customers SET TBLPROPERTIES ('delta.columnMapping.mode' = 'name');
ALTER TABLE dev.bronze.customers RENAME COLUMN export_date TO snapshot_date;
