-- Databricks for Data Engineers | Section 20.3 Data Quality Monitoring | Anomaly detection

SELECT *
FROM system.data_quality_monitoring.table_results
WHERE catalog_name = 'prod' AND schema_name = 'gold'
ORDER BY event_time DESC
LIMIT 50;
