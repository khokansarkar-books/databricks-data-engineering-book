-- Databricks for Data Engineers | Section 10.3 COPY INTO: Idempotent Batch Loads | Loading ShopSphere's daily CRM exports

-- Replace the full-reload table from Section 5.3; otherwise COPY INTO
-- would load the files already in it a second time.
DROP TABLE IF EXISTS dev.bronze.customers;

-- A schemaless table is fine: COPY INTO sets the schema on the first load
CREATE TABLE dev.bronze.customers;

COPY INTO dev.bronze.customers
FROM (
  SELECT *,
         current_timestamp()  AS _ingested_at,
         _metadata.file_path  AS _source_file
  FROM '/Volumes/dev/raw/landing/crm/'
)
FILEFORMAT = CSV
PATTERN = '*/customers.csv'
FORMAT_OPTIONS ('header' = 'true', 'inferSchema' = 'true', 'mergeSchema' = 'true')
COPY_OPTIONS ('mergeSchema' = 'true');
