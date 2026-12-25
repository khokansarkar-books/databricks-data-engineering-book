-- Databricks for Data Engineers | Section 13.4 Building ShopSphere's Gold Tables | A dimension

CREATE OR REPLACE MATERIALIZED VIEW dev.gold.dim_customer (
  customer_id  STRING NOT NULL,
  city         STRING,
  region       STRING,
  loyalty_tier STRING,
  valid_from   DATE,
  valid_to     DATE,
  is_current   BOOLEAN
)
COMMENT 'Customers with full history of city, region and tier'
AS SELECT customer_id, city, region, loyalty_tier,
          __START_AT AS valid_from,
          __END_AT   AS valid_to,
          __END_AT IS NULL AS is_current
FROM dev.silver.customers_history;
