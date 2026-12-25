-- Databricks for Data Engineers | Section 20.2 Job and Pipeline Health | Pipeline health from the event log

SELECT date(timestamp) AS day,
       sum(details:flow_progress:data_quality:dropped_records::BIGINT) AS dropped
FROM event_log(TABLE(prod.silver.orders_valid))
WHERE event_type = 'flow_progress'
GROUP BY ALL
ORDER BY day DESC;
