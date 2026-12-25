-- Databricks for Data Engineers | Section 20.4 Alerts | SQL alerts

-- Alert: orders_freshness
SELECT timestampdiff(MINUTE, max(order_ts), current_timestamp()) AS minutes_since_last_order
FROM prod.silver.orders;
