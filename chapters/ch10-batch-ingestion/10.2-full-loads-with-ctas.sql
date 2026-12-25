-- Databricks for Data Engineers | Section 10.2 read_files for One-Off and Full Loads | Full loads with CTAS

CREATE OR REPLACE TABLE dev.bronze.products AS
SELECT *, current_timestamp() AS _ingested_at, _metadata.file_path AS _source_file
FROM read_files('/Volumes/dev/raw/landing/reference/products.csv',
                format => 'csv', header => true,
                schemaHints => 'price DOUBLE');
