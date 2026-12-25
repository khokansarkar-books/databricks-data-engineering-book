-- Databricks for Data Engineers | Section 5.4 MERGE: Applying Changes | The MERGE statement

MERGE INTO dev.silver.orders AS t
USING (
  -- One row per order: its latest event, plus the time it was first placed
  SELECT *,
         min(event_ts) OVER (PARTITION BY order_id) AS first_ts
  FROM dev.bronze.orders_cdc
  WHERE quantity > 0
  QUALIFY row_number() OVER (PARTITION BY order_id ORDER BY event_ts DESC) = 1
) AS s
ON t.order_id = s.order_id

WHEN MATCHED AND s.event_ts > t.updated_at THEN
  UPDATE SET t.status = s.status, t.updated_at = s.event_ts

WHEN NOT MATCHED THEN
  INSERT (order_id, customer_id, store_id, product_id, quantity,
          unit_price, status, order_ts, updated_at)
  VALUES (s.order_id, s.customer_id, s.store_id, s.product_id, s.quantity,
          s.unit_price, s.status, s.first_ts, s.event_ts);
