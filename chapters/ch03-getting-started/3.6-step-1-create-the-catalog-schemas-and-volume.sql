-- Databricks for Data Engineers | Section 3.6 Setting Up ShopSphere | Step 1: Create the catalog, schemas and volume

CREATE CATALOG IF NOT EXISTS dev;
USE CATALOG dev;

CREATE SCHEMA IF NOT EXISTS raw    COMMENT 'Landing zone for files from source systems';
CREATE SCHEMA IF NOT EXISTS bronze COMMENT 'Raw, append-only copies of every source';
CREATE SCHEMA IF NOT EXISTS silver COMMENT 'Cleaned, deduplicated, conformed data';
CREATE SCHEMA IF NOT EXISTS gold   COMMENT 'Business-ready tables';

CREATE VOLUME IF NOT EXISTS raw.landing COMMENT 'Sample files for ShopSphere';
