-- Databricks for Data Engineers | Section 8.5 Lineage and Audit with System Tables | Lineage: automatic and down to the column

-- What feeds the daily sales table?
SELECT DISTINCT source_table_full_name, entity_type, entity_id
FROM system.access.table_lineage
WHERE target_table_full_name = 'prod.gold.daily_sales'
  AND event_date >= current_date() - INTERVAL 30 DAYS;
