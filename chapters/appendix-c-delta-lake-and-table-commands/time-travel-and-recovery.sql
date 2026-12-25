-- Databricks for Data Engineers | Appendix C: Delta Lake and Table Commands | Time travel and recovery

SELECT * FROM silver.orders VERSION AS OF 42;
SELECT * FROM silver.orders TIMESTAMP AS OF '2026-11-01T06:00:00';

RESTORE TABLE silver.orders TO VERSION AS OF 42;     -- undo bad writes
UNDROP TABLE silver.orders;                          -- managed tables, within the retention window
UNDROP SCHEMA silver;                                -- schemas and catalogs too (GA since December 2026)
