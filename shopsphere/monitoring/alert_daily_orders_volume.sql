-- Alert: daily_orders_volume (Section 20.4)
-- Condition: ratio_to_average < 0.6.
-- Column names match gold.daily_sales as built in Section 13.4 (see ERRATA.md).
WITH daily AS (
  SELECT order_date, sum(orders) AS orders
  FROM prod.gold.daily_sales
  WHERE order_date >= current_date() - INTERVAL 29 DAYS
  GROUP BY order_date
)
SELECT max_by(orders, order_date) / avg(orders) AS ratio_to_average
FROM daily;
