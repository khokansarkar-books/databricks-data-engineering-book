-- Databricks for Data Engineers | Appendix C: Delta Lake and Table Commands | Changing data

MERGE INTO silver.customers AS t
USING updates AS s
  ON t.customer_id = s.customer_id
WHEN MATCHED AND s.updated_at > t.updated_at THEN UPDATE SET *
WHEN NOT MATCHED THEN INSERT *
WHEN NOT MATCHED BY SOURCE AND t.is_active THEN UPDATE SET is_active = false;

UPDATE silver.products SET category = 'Snacks' WHERE category = 'snack';
DELETE FROM silver.customers WHERE customer_id = 'C123';   -- e.g. a deletion request
INSERT OVERWRITE silver.daily_snapshot SELECT * FROM staging_snapshot;
INSERT INTO silver.orders REPLACE WHERE order_date = '2026-11-01' SELECT * FROM fixed_orders;
