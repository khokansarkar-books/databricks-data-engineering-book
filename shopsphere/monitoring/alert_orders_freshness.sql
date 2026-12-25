-- Alert: orders_freshness (Section 20.4)
-- Condition: minutes_since_last_order > 120. Schedule: every 15 minutes, 09:00-22:00.
-- silver.orders keeps the time of each order's latest event as event_ts (see ERRATA.md).
SELECT timestampdiff(MINUTE, max(event_ts), current_timestamp()) AS minutes_since_last_order
FROM prod.silver.orders;
