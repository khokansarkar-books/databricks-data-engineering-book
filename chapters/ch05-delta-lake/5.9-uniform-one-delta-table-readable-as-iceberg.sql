-- Databricks for Data Engineers | Section 5.9 Interoperability: UniForm and Iceberg | UniForm: one Delta table, readable as Iceberg

ALTER TABLE dev.gold.daily_sales SET TBLPROPERTIES (
  'delta.enableIcebergCompatV2' = 'true',
  'delta.universalFormat.enabledFormats' = 'iceberg'
);
