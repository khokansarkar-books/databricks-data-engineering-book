-- Databricks for Data Engineers | Section 20.2 Job and Pipeline Health | Failure rate and duration per job, last 7 days

WITH latest_jobs AS (
  SELECT workspace_id, job_id, name
  FROM system.lakeflow.jobs
  QUALIFY row_number() OVER (PARTITION BY workspace_id, job_id ORDER BY change_time DESC) = 1
),
runs AS (
  SELECT workspace_id, job_id, run_id,
         min(period_start_time) AS started,
         max(period_end_time)   AS ended,
         max_by(result_state, period_end_time) AS result_state
  FROM system.lakeflow.job_run_timeline
  WHERE period_start_time >= current_date() - INTERVAL 7 DAYS
  GROUP BY ALL
)
SELECT j.name,
       count(*) AS runs,
       count_if(r.result_state <> 'SUCCEEDED') AS not_succeeded,
       round(avg(timestampdiff(MINUTE, r.started, r.ended)), 1) AS avg_minutes,
       max(timestampdiff(MINUTE, r.started, r.ended)) AS max_minutes
FROM runs r
LEFT JOIN latest_jobs j USING (workspace_id, job_id)
WHERE r.result_state IS NOT NULL
GROUP BY j.name
ORDER BY not_succeeded DESC, avg_minutes DESC;
