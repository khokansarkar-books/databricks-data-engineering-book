-- ShopSphere medallion pipeline: bronze (Sections 10.2, 11.6, 12.5 and 15.4)
-- Every landing folder is ingested incrementally with read_files (Auto Loader).
-- ${landing_path} comes from the pipeline configuration in
-- resources/medallion.pipeline.yml, so the same code runs in dev, staging and prod.

-- Orders change feed (Section 15.4)
CREATE OR REFRESH STREAMING TABLE bronze.orders_cdc
COMMENT 'Order change events (INSERT, UPDATE) from the order system'
AS SELECT *, current_timestamp() AS _ingested_at, _metadata.file_path AS _source_file
FROM STREAM read_files('${landing_path}/orders/', format => 'json',
  schemaHints => 'order_id BIGINT, quantity INT, unit_price DOUBLE, event_ts TIMESTAMP, order_ts TIMESTAMP');

-- CRM daily exports (Section 10.3 uses COPY INTO; in the pipeline the same
-- files are read incrementally so AUTO CDC can stream from them, Section 12.5)
CREATE OR REFRESH STREAMING TABLE bronze.customers
COMMENT 'Daily full exports from the CRM'
AS SELECT *, current_timestamp() AS _ingested_at, _metadata.file_path AS _source_file
FROM STREAM read_files('${landing_path}/crm/', format => 'csv', header => true,
  schemaHints => 'customer_id STRING, export_date DATE');

-- Clickstream (Section 11.6)
CREATE OR REFRESH STREAMING TABLE bronze.clicks
COMMENT 'Raw click events, one file per hour'
AS SELECT *, current_timestamp() AS _ingested_at, _metadata.file_path AS _source_file
FROM STREAM read_files('${landing_path}/clickstream/', format => 'json',
  schemaHints => 'customer_id STRING, event_ts TIMESTAMP');

-- Shelf sensors (Section 11.6)
CREATE OR REFRESH STREAMING TABLE bronze.shelf_readings
COMMENT 'Shelf sensor readings, ingested incrementally'
AS SELECT *, current_timestamp() AS _ingested_at, _metadata.file_path AS _source_file
FROM STREAM read_files('${landing_path}/sensors/', format => 'json',
  schemaHints => 'reading_ts TIMESTAMP, stock_level INT, temperature_c DOUBLE',
  schemaEvolutionMode => 'rescue');

-- Reference data: small full reloads (Section 10.2)
CREATE OR REFRESH MATERIALIZED VIEW bronze.products
COMMENT 'Product reference file, fully reloaded'
AS SELECT *, current_timestamp() AS _ingested_at, _metadata.file_path AS _source_file
FROM read_files('${landing_path}/reference/products.csv', format => 'csv', header => true,
  schemaHints => 'product_id STRING, price DOUBLE');

CREATE OR REFRESH MATERIALIZED VIEW bronze.stores
COMMENT 'Store reference file, fully reloaded'
AS SELECT *, current_timestamp() AS _ingested_at, _metadata.file_path AS _source_file
FROM read_files('${landing_path}/reference/stores.csv', format => 'csv', header => true,
  schemaHints => 'store_id STRING');
