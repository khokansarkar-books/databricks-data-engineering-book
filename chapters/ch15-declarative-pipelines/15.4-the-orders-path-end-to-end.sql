-- Databricks for Data Engineers | Section 15.4 ShopSphere's Full Pipeline | The orders path, end to end

-- 01_bronze.sql
CREATE OR REFRESH STREAMING TABLE dev.bronze.orders_cdc
AS SELECT *, current_timestamp() AS _ingested_at, _metadata.file_path AS _source_file
FROM STREAM read_files('/Volumes/dev/raw/landing/orders/', format => 'json',
  schemaHints => 'order_id BIGINT, quantity INT, unit_price DOUBLE, event_ts TIMESTAMP, order_ts TIMESTAMP');

-- 02_silver.sql
CREATE OR REFRESH STREAMING TABLE dev.silver.orders_valid (
  CONSTRAINT has_order_id      EXPECT (order_id IS NOT NULL) ON VIOLATION FAIL UPDATE,
  CONSTRAINT positive_quantity EXPECT (quantity > 0)         ON VIOLATION DROP ROW,
  CONSTRAINT known_status      EXPECT (status IN ('PLACED', 'SHIPPED', 'CANCELLED'))
)
AS SELECT * FROM STREAM(dev.bronze.orders_cdc);

CREATE OR REFRESH STREAMING TABLE dev.silver.orders_quarantine
AS SELECT *, current_timestamp() AS quarantined_at
FROM STREAM(dev.bronze.orders_cdc)
WHERE quantity IS NULL OR quantity <= 0;

CREATE OR REFRESH STREAMING TABLE dev.silver.orders;

CREATE FLOW orders_apply AS AUTO CDC INTO dev.silver.orders
FROM STREAM(dev.silver.orders_valid)
KEYS (order_id)
APPLY AS DELETE WHEN op = 'DELETE'
SEQUENCE BY event_ts
COLUMNS * EXCEPT (op, _rescued_data, _ingested_at, _source_file)
STORED AS SCD TYPE 1;

-- 03_gold.sql: fact_sales, daily_sales and the rest, as in Section 13.4,
-- written as CREATE OR REFRESH MATERIALIZED VIEW
