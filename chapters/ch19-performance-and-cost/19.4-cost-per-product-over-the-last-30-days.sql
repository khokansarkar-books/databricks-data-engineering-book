-- Databricks for Data Engineers | Section 19.4 Understanding the Bill with System Tables | Cost per product over the last 30 days

SELECT u.billing_origin_product,
       round(sum(u.usage_quantity), 1) AS dbus,
       round(sum(u.usage_quantity * lp.pricing.effective_list.default), 2) AS list_cost_usd
FROM system.billing.usage u
JOIN system.billing.list_prices lp
  ON u.sku_name = lp.sku_name
 AND u.cloud = lp.cloud
 AND u.usage_start_time >= lp.price_start_time
 AND (lp.price_end_time IS NULL OR u.usage_start_time < lp.price_end_time)
WHERE u.usage_date >= current_date() - INTERVAL 30 DAYS
GROUP BY u.billing_origin_product
ORDER BY list_cost_usd DESC;
