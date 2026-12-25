-- Databricks for Data Engineers | Section 5.6 Time Travel, History and Restore | Query an old version

SELECT count(*) FROM dev.silver.orders VERSION AS OF 3;
SELECT count(*) FROM dev.silver.orders TIMESTAMP AS OF '2026-11-15 09:00:00';
