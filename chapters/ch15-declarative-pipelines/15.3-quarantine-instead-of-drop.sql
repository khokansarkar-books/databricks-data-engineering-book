-- Databricks for Data Engineers | Section 15.3 Expectations: Data Quality Rules | Quarantine instead of drop

CREATE OR REFRESH STREAMING TABLE orders_quarantine
COMMENT 'Order events that failed validation, kept for review'
AS SELECT *, current_timestamp() AS quarantined_at
FROM STREAM(orders_cdc)
WHERE NOT (quantity > 0) OR quantity IS NULL;
