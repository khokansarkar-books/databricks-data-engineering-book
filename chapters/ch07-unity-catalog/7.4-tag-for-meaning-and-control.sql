-- Databricks for Data Engineers | Section 7.4 Discovery: Comments, Tags and Catalog Explorer | Tag for meaning and control

ALTER TABLE dev.silver.customers SET TAGS ('domain' = 'customer', 'owner_team' = 'crm');
ALTER TABLE dev.silver.customers ALTER COLUMN email SET TAGS ('pii' = 'email');
