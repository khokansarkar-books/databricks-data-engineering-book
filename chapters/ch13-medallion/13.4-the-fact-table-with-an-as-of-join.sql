-- Databricks for Data Engineers | Section 13.4 Building ShopSphere's Gold Tables | The fact table, with an as-of join

CREATE OR REPLACE MATERIALIZED VIEW dev.gold.fact_sales
CLUSTER BY AUTO
AS SELECT
  o.order_id,
  to_date(o.order_ts)               AS order_date,
  o.customer_id,
  o.product_id,
  o.store_id,
  c.region                          AS customer_region,
  o.quantity,
  o.unit_price,
  round(o.quantity * o.unit_price, 2) AS revenue,
  o.status
FROM dev.silver.orders o
LEFT JOIN dev.gold.dim_customer c
  ON  o.customer_id = c.customer_id
  AND to_date(o.order_ts) >= c.valid_from
  AND (to_date(o.order_ts) < c.valid_to OR c.valid_to IS NULL);
