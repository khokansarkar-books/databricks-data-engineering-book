-- Databricks for Data Engineers | Appendix C: Delta Lake and Table Commands | Schema | Fragment: part of a larger file, not runnable on its own

ALTER TABLE silver.orders ADD COLUMN channel STRING COMMENT 'web, app or store';
ALTER TABLE silver.orders ALTER COLUMN channel SET NOT NULL;
ALTER TABLE silver.orders RENAME COLUMN channel TO sales_channel;  -- needs column mapping
ALTER TABLE silver.orders ADD CONSTRAINT qty_positive CHECK (quantity > 0);
MERGE WITH SCHEMA EVOLUTION INTO silver.orders AS t USING s ON ... ;
