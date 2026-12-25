-- Databricks for Data Engineers | Appendix C: Delta Lake and Table Commands | Governance on tables

COMMENT ON TABLE prod.gold.fact_sales IS 'One row per order line';
ALTER TABLE prod.silver.customers ALTER COLUMN email SET MASK prod.security.mask_email;
ALTER TABLE prod.gold.fact_sales SET ROW FILTER prod.security.store_filter ON (store_id);
ALTER TABLE prod.silver.customers SET TAGS ('pii' = 'true');
GRANT SELECT ON TABLE prod.gold.fact_sales TO `analysts`;
REVOKE SELECT ON TABLE prod.gold.fact_sales FROM `analysts`;
