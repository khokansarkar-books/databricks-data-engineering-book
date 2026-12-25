-- Databricks for Data Engineers | Section 9.1 Delta Sharing | Sharing ShopSphere's sales data with finance

CREATE SHARE finance_sales COMMENT 'Daily sales for the finance team';
ALTER SHARE finance_sales ADD TABLE prod.gold.daily_sales;
ALTER SHARE finance_sales ADD TABLE prod.gold.store_performance;

CREATE RECIPIENT finance_team
USING ID 'aws:ap-south-1:<finance-metastore-id>';   -- their sharing identifier

GRANT SELECT ON SHARE finance_sales TO RECIPIENT finance_team;
