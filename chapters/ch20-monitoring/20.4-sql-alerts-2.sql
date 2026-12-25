-- Databricks for Data Engineers | Section 20.4 Alerts | SQL alerts

-- Alert: daily_orders_volume
WITH daily AS (
  SELECT order_date, sum(orders) AS orders
  FROM prod.gold.daily_sales
  WHERE order_date >= current_date() - INTERVAL 29 DAYS
  GROUP BY order_date
)
SELECT max_by(orders, order_date) / avg(orders) AS ratio_to_average
FROM daily;
