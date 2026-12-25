-- Databricks for Data Engineers | Section 11.2 Your First Auto Loader Stream

SELECT date(event_ts) AS day, count(*) AS clicks, count(DISTINCT _source_file) AS files
FROM dev.bronze.clicks
GROUP BY ALL ORDER BY day;
