-- Databricks for Data Engineers | Section 10.4 File Formats and Their Quirks

-- ShopSphere's product IDs stay strings, whatever inference thinks
SELECT * FROM read_files('/Volumes/dev/raw/landing/reference/products.csv',
  format => 'csv', header => true,
  schemaHints => 'product_id STRING, price DOUBLE');
