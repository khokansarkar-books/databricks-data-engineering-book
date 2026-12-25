-- Databricks for Data Engineers | Section 8.4 Attribute-Based Access Control | Step 2: Write one policy for the whole catalog

CREATE POLICY mask_pii_email
ON CATALOG prod
COMMENT 'Mask every email column outside pii-readers and the prod service principal'
COLUMN MASK prod.governance.mask_email
TO `account users`
EXCEPT `pii-readers`, `sp-shopsphere-prod`
FOR TABLES
MATCH COLUMNS has_tag_value('pii', 'email') AS email_col
ON COLUMN email_col;
