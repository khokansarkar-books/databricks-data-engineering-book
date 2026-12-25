-- Databricks for Data Engineers | Section 12.5 AUTO CDC: Applying Changes Declaratively | Customers: SCD Type 2 with selected history

CREATE OR REFRESH STREAMING TABLE dev.silver.customers_history;

CREATE FLOW customers_apply AS AUTO CDC INTO dev.silver.customers_history
FROM STREAM(dev.bronze.customers)
KEYS (customer_id)
SEQUENCE BY export_date
COLUMNS * EXCEPT (_ingested_at, _source_file, _rescued_data)
STORED AS SCD TYPE 2
TRACK HISTORY ON city, region, loyalty_tier;
