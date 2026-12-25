-- Databricks for Data Engineers | Section 15.5 Running Pipelines | The event log

SELECT timestamp,
       details:flow_progress:data_quality:dropped_records AS dropped,
       details:flow_progress:data_quality:expectations    AS expectations
FROM event_log(TABLE(dev.silver.orders_valid))
WHERE event_type = 'flow_progress'
  AND details:flow_progress:data_quality IS NOT NULL
ORDER BY timestamp DESC;
