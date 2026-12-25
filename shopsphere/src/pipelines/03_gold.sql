-- ShopSphere medallion pipeline: gold (Sections 13.3, 13.4 and 23.1)
-- Written as CREATE OR REFRESH MATERIALIZED VIEW, as Section 15.4 says.

CREATE OR REFRESH MATERIALIZED VIEW gold.dim_customer (
  customer_id  STRING NOT NULL,
  city         STRING,
  region       STRING,
  loyalty_tier STRING,
  valid_from   DATE,
  valid_to     DATE,
  is_current   BOOLEAN
)
COMMENT 'Customers with full history of city, region and tier'
AS SELECT customer_id, city, region, loyalty_tier,
          __START_AT AS valid_from,
          __END_AT   AS valid_to,
          __END_AT IS NULL AS is_current
FROM silver.customers_history;

CREATE OR REFRESH MATERIALIZED VIEW gold.dim_product
COMMENT 'Products'
AS SELECT product_id, name, category, price FROM silver.products;

CREATE OR REFRESH MATERIALIZED VIEW gold.dim_store
COMMENT 'Stores'
AS SELECT store_id, city, region FROM silver.stores;

CREATE OR REFRESH MATERIALIZED VIEW gold.dim_date
COMMENT 'Calendar for 2026 and 2027'
AS SELECT d AS date_key, year(d) AS year, month(d) AS month, day(d) AS day,
          date_format(d, 'EEEE') AS weekday, dayofweek(d) IN (1, 7) AS is_weekend
FROM (SELECT explode(sequence(DATE'2026-01-01', DATE'2027-12-31', INTERVAL 1 DAY)) AS d);

-- The fact table, with an as-of join to the customer's version at order time
CREATE OR REFRESH MATERIALIZED VIEW gold.fact_sales
CLUSTER BY AUTO
COMMENT 'One row per order, with the customer region at the time of the order'
AS SELECT
  o.order_id,
  to_date(p.order_ts)                 AS order_date,
  o.customer_id,
  o.product_id,
  o.store_id,
  c.region                            AS customer_region,
  o.quantity,
  o.unit_price,
  round(o.quantity * o.unit_price, 2) AS revenue,
  o.status
FROM silver.orders o
JOIN silver.order_placed p USING (order_id)
LEFT JOIN gold.dim_customer c
  ON  o.customer_id = c.customer_id
  AND to_date(p.order_ts) >= c.valid_from
  AND (to_date(p.order_ts) < c.valid_to OR c.valid_to IS NULL);

CREATE OR REFRESH MATERIALIZED VIEW gold.daily_sales
COMMENT 'Orders, revenue and cancellations per day and store city'
AS SELECT f.order_date, s.city, s.region,
       count(*)                                AS orders,
       sum(f.revenue)                          AS revenue,
       sum(CASE WHEN f.status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_orders
FROM gold.fact_sales f
JOIN silver.stores s USING (store_id)
GROUP BY ALL;

CREATE OR REFRESH MATERIALIZED VIEW gold.store_performance
COMMENT 'Revenue and orders per store, used by the store assistant app (Section 21.4)'
AS SELECT s.store_id,
          concat(s.city, ' (', s.store_id, ')') AS store_name,
          s.city, s.region,
          count(*)                                               AS orders,
          round(sum(CASE WHEN f.status <> 'CANCELLED' THEN f.revenue ELSE 0 END), 2) AS revenue,
          sum(CASE WHEN f.status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_orders,
          max(coalesce(r.low_stock_readings, 0))                  AS low_stock_readings
FROM gold.fact_sales f
JOIN silver.stores s USING (store_id)
LEFT JOIN (SELECT store_id, count(*) AS low_stock_readings
           FROM silver.shelf_readings WHERE stock_level < 5
           GROUP BY store_id) r USING (store_id)
GROUP BY s.store_id, s.city, s.region;

CREATE OR REFRESH MATERIALIZED VIEW gold.customer_ltv
COMMENT 'Lifetime orders and revenue per customer, excluding cancelled orders'
AS SELECT customer_id,
          count(*)                    AS orders,
          round(sum(revenue), 2)      AS lifetime_revenue,
          min(order_date)             AS first_order_date,
          max(order_date)             AS last_order_date
FROM gold.fact_sales
WHERE status <> 'CANCELLED'
GROUP BY customer_id;
