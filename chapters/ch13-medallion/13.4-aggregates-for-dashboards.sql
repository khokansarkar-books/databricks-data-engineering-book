-- Databricks for Data Engineers | Section 13.4 Building ShopSphere's Gold Tables | Aggregates for dashboards

CREATE OR REPLACE MATERIALIZED VIEW dev.gold.daily_sales AS
SELECT f.order_date, s.city, s.region,
       count(*)                                AS orders,
       sum(f.revenue)                          AS revenue,
       sum(CASE WHEN f.status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_orders
FROM dev.gold.fact_sales f
JOIN dev.silver.stores s USING (store_id)
GROUP BY ALL;
