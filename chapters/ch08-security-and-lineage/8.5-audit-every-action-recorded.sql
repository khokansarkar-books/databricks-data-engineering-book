-- Databricks for Data Engineers | Section 8.5 Lineage and Audit with System Tables | Audit: every action, recorded

-- Who changed permissions in the prod catalog this week?
SELECT event_time, user_identity.email, action_name, request_params
FROM system.access.audit
WHERE service_name = 'unityCatalog'
  AND action_name = 'updatePermissions'
  AND event_date >= current_date() - INTERVAL 7 DAYS
ORDER BY event_time DESC;
