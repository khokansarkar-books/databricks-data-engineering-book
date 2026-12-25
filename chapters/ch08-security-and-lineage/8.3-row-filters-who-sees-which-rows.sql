-- Databricks for Data Engineers | Section 8.3 Row Filters and Column Masks | Row filters: who sees which rows

CREATE TABLE prod.governance.region_access (group_name STRING, region STRING);
INSERT INTO prod.governance.region_access VALUES
  ('store-managers-west', 'West'), ('store-managers-north', 'North'),
  ('store-managers-south', 'South'), ('store-managers-east', 'East');

CREATE FUNCTION prod.governance.region_filter(row_region STRING)
RETURN is_account_group_member('shopsphere-admins')
    OR is_account_group_member('analysts')
    OR EXISTS (SELECT 1 FROM prod.governance.region_access a
               WHERE a.region = row_region
                 AND is_account_group_member(a.group_name));

ALTER TABLE prod.silver.customers
SET ROW FILTER prod.governance.region_filter ON (region);
