-- Databricks for Data Engineers | Section 5.9 Interoperability: UniForm and Iceberg | Managed Iceberg tables

CREATE TABLE dev.gold.daily_sales_iceberg
USING ICEBERG
AS SELECT * FROM dev.gold.daily_sales;
