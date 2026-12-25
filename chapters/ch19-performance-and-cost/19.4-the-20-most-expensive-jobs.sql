-- Databricks for Data Engineers | Section 19.4 Understanding the Bill with System Tables | The 20 most expensive jobs

WITH latest_jobs AS (
  SELECT workspace_id, job_id, name
  FROM system.lakeflow.jobs
  QUALIFY row_number() OVER (PARTITION BY workspace_id, job_id ORDER BY change_time DESC) = 1
)
SELECT j.name,
       u.usage_metadata.job_id,
       round(sum(u.usage_quantity), 1) AS dbus
FROM system.billing.usage u
LEFT JOIN latest_jobs j
  ON u.workspace_id = j.workspace_id AND u.usage_metadata.job_id = j.job_id
WHERE u.usage_date >= current_date() - INTERVAL 30 DAYS
  AND u.usage_metadata.job_id IS NOT NULL
GROUP BY ALL
ORDER BY dbus DESC
LIMIT 20;
