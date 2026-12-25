-- Databricks for Data Engineers | Section 21.6 External BI Tools and Delta Sharing | Delta Sharing

CREATE SHARE supplier_acme_share COMMENT 'Weekly product sales for Acme Foods';

ALTER SHARE supplier_acme_share
  ADD TABLE prod.gold.weekly_product_sales
  PARTITION (supplier_id = 'ACME');

CREATE RECIPIENT acme_foods COMMENT 'Acme Foods data team';
GRANT SELECT ON SHARE supplier_acme_share TO RECIPIENT acme_foods;
