-- Expected results after the generator (days = 3) and a full refresh of
-- shopsphere_medallion. Set :catalog to your catalog (dev or staging).
-- shopsphere_integration_test checks the same numbers automatically.
SELECT 'bronze.orders_cdc'        AS table_name, count(*) AS actual, 1950  AS expected FROM IDENTIFIER(:catalog || '.bronze.orders_cdc')
UNION ALL SELECT 'bronze.customers',         count(*), 3000  FROM IDENTIFIER(:catalog || '.bronze.customers')
UNION ALL SELECT 'bronze.clicks',            count(*), 14400 FROM IDENTIFIER(:catalog || '.bronze.clicks')
UNION ALL SELECT 'bronze.shelf_readings',    count(*), 28800 FROM IDENTIFIER(:catalog || '.bronze.shelf_readings')
UNION ALL SELECT 'silver.orders_valid',      count(*), 1918  FROM IDENTIFIER(:catalog || '.silver.orders_valid')
UNION ALL SELECT 'silver.orders_quarantine', count(*), 32    FROM IDENTIFIER(:catalog || '.silver.orders_quarantine')
UNION ALL SELECT 'silver.orders',            count(*), 1476  FROM IDENTIFIER(:catalog || '.silver.orders')
UNION ALL SELECT 'silver.customers_history', count(*), 1187  FROM IDENTIFIER(:catalog || '.silver.customers_history')
UNION ALL SELECT 'gold.fact_sales',          count(*), 1476  FROM IDENTIFIER(:catalog || '.gold.fact_sales')
UNION ALL SELECT 'gold.daily_sales',         count(*), 15    FROM IDENTIFIER(:catalog || '.gold.daily_sales')
UNION ALL SELECT 'gold.store_performance',   count(*), 5     FROM IDENTIFIER(:catalog || '.gold.store_performance')
UNION ALL SELECT 'gold.customer_ltv',        count(*), 706   FROM IDENTIFIER(:catalog || '.gold.customer_ltv');
-- gold.fact_sales revenue: 11,606,253.87 (all statuses).
-- Orders by status: PLACED 1,034, SHIPPED 228, CANCELLED 214.
