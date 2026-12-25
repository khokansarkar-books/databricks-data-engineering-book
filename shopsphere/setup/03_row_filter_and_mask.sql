-- Sections 8.3 and 8.4: row filter by region, email mask and an ABAC policy.
-- Run after the first pipeline update, when the tables exist.
-- The book applies these to prod.silver.customers; in the pipeline the customer
-- table is silver.customers_history (SCD Type 2), so they are applied there.
-- silver.customers_history is a streaming table owned by the pipeline. If your
-- workspace refuses ALTER TABLE on it, declare the filter and mask in the
-- pipeline's CREATE OR REFRESH STREAMING TABLE statement instead, or use the
-- ABAC policy (Option B), which covers pipeline tables too. Not yet tested.

CREATE TABLE IF NOT EXISTS prod.governance.region_access (group_name STRING, region STRING);
INSERT OVERWRITE prod.governance.region_access VALUES
  ('store-managers-west', 'West'), ('store-managers-north', 'North'),
  ('store-managers-south', 'South'), ('store-managers-east', 'East');

CREATE OR REPLACE FUNCTION prod.governance.region_filter(row_region STRING)
RETURN is_account_group_member('shopsphere-admins')
    OR is_account_group_member('analysts')
    OR EXISTS (SELECT 1 FROM prod.governance.region_access a
               WHERE a.region = row_region
                 AND is_account_group_member(a.group_name));

ALTER TABLE prod.silver.customers_history
SET ROW FILTER prod.governance.region_filter ON (region);

CREATE OR REPLACE FUNCTION prod.governance.mask_email(email STRING)
RETURN CASE
  WHEN is_account_group_member('pii-readers') THEN email
  ELSE concat('***@', split_part(email, '@', 2))
END;

-- Option A (Section 8.3): one column mask on one table
ALTER TABLE prod.silver.customers_history
ALTER COLUMN email SET MASK prod.governance.mask_email;

-- Option B (Section 8.4): tag the column and let one ABAC policy mask every
-- tagged email column in the catalog. Use A or B, not both.
-- ALTER TABLE prod.silver.customers_history ALTER COLUMN email SET TAGS ('pii' = 'email');
-- CREATE POLICY mask_pii_email
-- ON CATALOG prod
-- COMMENT 'Mask every email column outside pii-readers and the prod service principal'
-- COLUMN MASK prod.governance.mask_email
-- TO `account users`
-- EXCEPT `pii-readers`, `sp-shopsphere-prod`
-- FOR TABLES
-- MATCH COLUMNS has_tag_value('pii', 'email') AS email_col
-- ON COLUMN email_col;
