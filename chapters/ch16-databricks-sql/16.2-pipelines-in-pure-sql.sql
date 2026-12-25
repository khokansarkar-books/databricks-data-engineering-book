-- Databricks for Data Engineers | Section 16.2 Pipelines in Pure SQL

-- Ingest new CRM files every hour
CREATE OR REFRESH STREAMING TABLE dev.bronze.customers_sql
SCHEDULE EVERY 1 HOUR
AS SELECT *, current_timestamp() AS _ingested_at
FROM STREAM read_files('/Volumes/dev/raw/landing/crm/', format => 'csv', header => true);

-- Rebuild a gold aggregate every 15 minutes
CREATE OR REPLACE MATERIALIZED VIEW dev.gold.hourly_clicks
SCHEDULE CRON '0 */15 * * * ?' AT TIME ZONE 'Asia/Kolkata'
AS SELECT date_trunc('hour', event_ts) AS hour, event_type, count(*) AS clicks
FROM dev.silver.clicks
GROUP BY ALL;
