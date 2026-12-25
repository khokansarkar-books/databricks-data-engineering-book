-- Databricks for Data Engineers | Section 6.4 OPTIMIZE, VACUUM and Predictive Optimization | VACUUM: delete files nobody needs

VACUUM dev.silver.orders;                     -- default 7-day retention
VACUUM dev.silver.orders DRY RUN;             -- list what would be deleted
