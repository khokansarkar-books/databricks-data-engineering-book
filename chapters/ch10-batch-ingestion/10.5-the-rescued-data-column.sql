-- Databricks for Data Engineers | Section 10.5 Bad Records and Rescued Data | The rescued data column

SELECT *
FROM read_files('/Volumes/dev/raw/landing/orders/',
  format => 'json',
  schema => 'op STRING, order_id BIGINT, customer_id STRING, store_id STRING, product_id STRING,
             quantity INT, unit_price DOUBLE, status STRING, event_ts TIMESTAMP',
  rescuedDataColumn => '_rescued_data')
WHERE _rescued_data IS NOT NULL;
