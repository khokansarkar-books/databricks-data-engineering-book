-- Databricks for Data Engineers | Section 8.4 Attribute-Based Access Control | Step 1: Tag the data

ALTER TABLE prod.silver.customers ALTER COLUMN email SET TAGS ('pii' = 'email');
