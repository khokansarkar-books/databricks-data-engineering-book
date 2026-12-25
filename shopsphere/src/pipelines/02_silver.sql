-- ShopSphere medallion pipeline: silver (Sections 12.5, 13.2, 15.3 and 15.4)

-- Orders: validate, quarantine, then apply the change feed (Section 15.4)
CREATE OR REFRESH STREAMING TABLE silver.orders_valid (
  CONSTRAINT has_order_id      EXPECT (order_id IS NOT NULL) ON VIOLATION FAIL UPDATE,
  CONSTRAINT positive_quantity EXPECT (quantity > 0)         ON VIOLATION DROP ROW,
  CONSTRAINT known_status      EXPECT (status IN ('PLACED', 'SHIPPED', 'CANCELLED'))
)
COMMENT 'Order events that passed validation'
AS SELECT * FROM STREAM(bronze.orders_cdc);

CREATE OR REFRESH STREAMING TABLE silver.orders_quarantine
COMMENT 'Order events that failed validation, kept for review with a reason'
AS SELECT *,
          CASE WHEN quantity IS NULL THEN 'quantity is missing'
               ELSE 'quantity is not positive' END AS quarantine_reason,
          current_timestamp() AS quarantined_at
FROM STREAM(bronze.orders_cdc)
WHERE quantity IS NULL OR quantity <= 0;

CREATE OR REFRESH STREAMING TABLE silver.orders
COMMENT 'Current state of every ShopSphere order (AUTO CDC, SCD Type 1)';

CREATE FLOW orders_apply AS AUTO CDC INTO silver.orders
FROM STREAM(silver.orders_valid)
KEYS (order_id)
APPLY AS DELETE WHEN op = 'DELETE'
SEQUENCE BY event_ts
COLUMNS * EXCEPT (op, _rescued_data, _ingested_at, _source_file)
STORED AS SCD TYPE 1;

-- When each order was first placed. silver.orders keeps only the latest
-- event, so order_ts (Sections 5.3 and 13.4) is derived here. See ERRATA.md.
CREATE OR REFRESH MATERIALIZED VIEW silver.order_placed
COMMENT 'Time each order was first placed'
AS SELECT order_id, min(event_ts) AS order_ts
FROM silver.orders_valid
GROUP BY order_id;

-- Customers: SCD Type 2 with selected history (Section 12.5)
CREATE OR REFRESH STREAMING TABLE silver.customers_history
COMMENT 'Customer versions; history kept for city, region and loyalty tier';

CREATE FLOW customers_apply AS AUTO CDC INTO silver.customers_history
FROM STREAM(bronze.customers)
KEYS (customer_id)
SEQUENCE BY export_date
COLUMNS * EXCEPT (_ingested_at, _source_file, _rescued_data)
STORED AS SCD TYPE 2
TRACK HISTORY ON city, region, loyalty_tier;

-- Clickstream (Section 13.2)
CREATE OR REFRESH STREAMING TABLE silver.clicks
COMMENT 'Cleaned, deduplicated click events'
AS SELECT DISTINCT
  event_id,
  session_id,
  customer_id,
  lower(event_type)           AS event_type,
  product_id,
  lower(device)               AS device,
  CAST(event_ts AS TIMESTAMP) AS event_ts,
  to_date(event_ts)           AS event_date
FROM STREAM(bronze.clicks)
WHERE event_id IS NOT NULL
  AND event_ts IS NOT NULL;

-- Shelf readings: deduplicate on shelf and time, flag impossible temperatures
-- (Section 13.2 table; the SQL is not printed in the book)
CREATE OR REFRESH STREAMING TABLE silver.shelf_readings
CLUSTER BY (shelf_id, reading_ts)
COMMENT 'Cleaned shelf sensor readings'
AS SELECT DISTINCT
  shelf_id, store_id, product_id, stock_level, temperature_c, reading_ts,
  temperature_c NOT BETWEEN -10 AND 50 AS temperature_suspect
FROM STREAM(bronze.shelf_readings)
WHERE shelf_id IS NOT NULL AND reading_ts IS NOT NULL;

-- Reference data (Section 13.2 table)
CREATE OR REFRESH MATERIALIZED VIEW silver.products
COMMENT 'Products, typed and conformed'
AS SELECT product_id, name, lower(category) AS category, CAST(price AS DOUBLE) AS price
FROM bronze.products;

CREATE OR REFRESH MATERIALIZED VIEW silver.stores
COMMENT 'Stores, typed and conformed'
AS SELECT store_id, city, region
FROM bronze.stores;
