-- Databricks for Data Engineers | Section 6.4 OPTIMIZE, VACUUM and Predictive Optimization | OPTIMIZE: compact and cluster

OPTIMIZE dev.silver.orders;          -- compact small files and apply clustering
OPTIMIZE dev.silver.orders FULL;     -- recluster every row (after changing keys)
