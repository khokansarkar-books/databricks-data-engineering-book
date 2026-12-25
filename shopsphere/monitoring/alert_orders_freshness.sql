-- Alert: orders_freshness (Section 20.4)
-- Condition: minutes_since_last_order > 120. Schedule: every 15 minutes, 09:00-22:00.
SELECT timestampdiff(MINUTE, max(order_ts), current_timestamp()) AS minutes_since_last_order
FROM prod.silver.orders;
