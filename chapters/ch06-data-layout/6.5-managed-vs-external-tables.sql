-- Databricks for Data Engineers | Section 6.5 Managed vs External Tables | Fragment: part of a larger file, not runnable on its own

-- Managed: no LOCATION clause
CREATE TABLE dev.silver.orders (...);

-- External: you choose the path
CREATE TABLE dev.bronze.legacy_feed (...)
LOCATION 's3://shopsphere-legacy/feed/';
