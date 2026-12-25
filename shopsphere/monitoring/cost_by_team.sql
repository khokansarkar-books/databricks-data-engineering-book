-- Databricks for Data Engineers | Section 19.4 Understanding the Bill with System Tables | Cost by team, using tags

SELECT coalesce(custom_tags['team'], 'untagged') AS team,
       round(sum(usage_quantity), 1) AS dbus
FROM system.billing.usage
WHERE usage_date >= date_trunc('MONTH', current_date())
GROUP BY ALL
ORDER BY dbus DESC;
