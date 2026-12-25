-- Databricks for Data Engineers | Section 7.3 Beyond Tables | Metric views: one definition of each number

SELECT region, MEASURE(revenue)
FROM dev.gold.sales_metrics
GROUP BY region;
