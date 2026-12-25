-- Databricks for Data Engineers | Section 5.3 Creating and Writing Tables | Create a table from files, in SQL

CREATE OR REPLACE TABLE dev.bronze.customers AS
SELECT *,
       current_timestamp()  AS _ingested_at,
       _metadata.file_path  AS _source_file
FROM read_files('/Volumes/dev/raw/landing/crm/*/customers.csv',
                format => 'csv', header => true);
