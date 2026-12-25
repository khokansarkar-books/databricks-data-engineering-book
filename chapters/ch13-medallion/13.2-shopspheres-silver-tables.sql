-- Databricks for Data Engineers | Section 13.2 Building ShopSphere's Silver Layer | ShopSphere's silver tables

CREATE OR REFRESH STREAMING TABLE dev.silver.clicks AS
SELECT DISTINCT
  event_id,
  session_id,
  customer_id,
  lower(event_type)          AS event_type,
  product_id,
  lower(device)              AS device,
  CAST(event_ts AS TIMESTAMP) AS event_ts,
  to_date(event_ts)          AS event_date
FROM STREAM(dev.bronze.clicks)
WHERE event_id IS NOT NULL
  AND event_ts IS NOT NULL;
