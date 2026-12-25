-- Databricks for Data Engineers | Section 11.6 Auto Loader in SQL and Declarative Pipelines

-- The Chapter 5 version was an ordinary table; a streaming table replaces it
DROP TABLE IF EXISTS dev.bronze.shelf_readings;

CREATE OR REFRESH STREAMING TABLE dev.bronze.shelf_readings
COMMENT 'Shelf sensor readings, ingested incrementally'
AS SELECT *,
          current_timestamp() AS _ingested_at,
          _metadata.file_path AS _source_file
FROM STREAM read_files(
  '/Volumes/dev/raw/landing/sensors/',
  format => 'json',
  schemaHints => 'reading_ts TIMESTAMP, stock_level INT, temperature_c DOUBLE',
  schemaEvolutionMode => 'rescue'
);
