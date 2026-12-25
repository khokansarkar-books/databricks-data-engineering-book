-- Databricks for Data Engineers | Section 2.6 How You Pay | Seeing where the money goes

SELECT usage_date,
       sku_name,
       SUM(usage_quantity) AS dbus
FROM system.billing.usage
WHERE usage_date >= current_date() - INTERVAL 30 DAYS
GROUP BY usage_date, sku_name
ORDER BY usage_date, dbus DESC;
