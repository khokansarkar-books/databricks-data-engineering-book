-- Databricks for Data Engineers | Section 12.4 SCD Type 1 and Type 2 | Querying an SCD Type 2 table

-- Current state
SELECT * FROM prod.silver.customers_history WHERE __END_AT IS NULL;

-- The customer's version at the time of each order
SELECT o.order_id, o.order_ts, c.city, c.region
FROM prod.silver.orders o
JOIN prod.silver.customers_history c
  ON  o.customer_id = c.customer_id
  AND o.order_ts >= c.__START_AT
  AND (o.order_ts < c.__END_AT OR c.__END_AT IS NULL);
