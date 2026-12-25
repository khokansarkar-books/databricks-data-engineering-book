-- Databricks for Data Engineers | Section 20.4 Alerts | SQL alerts

-- Alert: daily_orders_volume
WITH daily AS (
  SELECT sale_date, sum(order_count) AS orders
  FROM prod.gold.daily_sales
  WHERE sale_date >= current_date() - INTERVAL 29 DAYS
  GROUP BY sale_date
)
SELECT max_by(orders, sale_date) / avg(orders) AS ratio_to_average
FROM daily;
