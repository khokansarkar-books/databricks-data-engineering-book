-- Databricks for Data Engineers | Section 10.2 read_files for One-Off and Full Loads

SELECT * FROM read_files(
  '/Volumes/dev/raw/landing/reference/products.csv',
  format => 'csv',
  header => true
);
