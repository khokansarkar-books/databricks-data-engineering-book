-- Databricks for Data Engineers | Section 6.3 Liquid Clustering | Letting Databricks choose: CLUSTER BY AUTO | Fragment: part of a larger file, not runnable on its own

CREATE TABLE dev.gold.daily_sales (...) CLUSTER BY AUTO;
ALTER TABLE dev.silver.orders CLUSTER BY AUTO;        -- existing tables too
