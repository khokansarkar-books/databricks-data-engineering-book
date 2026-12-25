-- Databricks for Data Engineers | Section 12.5 AUTO CDC: Applying Changes Declaratively | Orders: SCD Type 1 from a change feed

-- These pipeline tables replace the hand-built dev.bronze.orders_cdc and
-- dev.silver.orders from Chapter 5: drop those two tables before the first run.

-- Bronze: the change events, ingested incrementally with Auto Loader
CREATE OR REFRESH STREAMING TABLE dev.bronze.orders_cdc AS
SELECT * FROM STREAM read_files(
  '/Volumes/dev/raw/landing/orders/',
  format => 'json',
  schemaHints => 'order_id BIGINT, quantity INT, unit_price DOUBLE, event_ts TIMESTAMP, order_ts TIMESTAMP');

-- Silver: the current state of every order
CREATE OR REFRESH STREAMING TABLE dev.silver.orders;

CREATE FLOW orders_apply AS AUTO CDC INTO dev.silver.orders
FROM STREAM(dev.bronze.orders_cdc)
KEYS (order_id)
APPLY AS DELETE WHEN op = 'DELETE'
SEQUENCE BY event_ts
COLUMNS * EXCEPT (op, _rescued_data)
STORED AS SCD TYPE 1;
