-- Section 3.6, Step 1: catalog, schemas and the landing volume.
-- Run once per environment in a SQL editor or notebook. Set :catalog to
-- dev, staging or prod. On Free Edition, if you cannot create catalogs,
-- use the built-in workspace catalog and skip the first line.
CREATE CATALOG IF NOT EXISTS IDENTIFIER(:catalog);
USE CATALOG IDENTIFIER(:catalog);

CREATE SCHEMA IF NOT EXISTS raw        COMMENT 'Landing zone for files from source systems';
CREATE SCHEMA IF NOT EXISTS bronze     COMMENT 'Raw, append-only copies of every source';
CREATE SCHEMA IF NOT EXISTS silver     COMMENT 'Cleaned, deduplicated, conformed data';
CREATE SCHEMA IF NOT EXISTS gold       COMMENT 'Business-ready tables';
CREATE SCHEMA IF NOT EXISTS marketing  COMMENT 'dbt marts for the marketing team (Section 16.4)';
CREATE SCHEMA IF NOT EXISTS governance COMMENT 'Row filters, masks and access tables (Chapter 8)';

CREATE VOLUME IF NOT EXISTS raw.landing COMMENT 'Sample files for ShopSphere';
CREATE VOLUME IF NOT EXISTS raw.exports COMMENT 'Per-store exports from shopsphere_daily';
