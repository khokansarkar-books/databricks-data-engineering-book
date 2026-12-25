-- Databricks for Data Engineers | Section 6.3 Liquid Clustering | Choosing keys yourself | Fragment: part of a larger file, not runnable on its own

CREATE TABLE dev.silver.shelf_readings (...) CLUSTER BY (store_id, reading_ts);

-- Change your mind later: no rewrite needed
ALTER TABLE dev.silver.shelf_readings CLUSTER BY (shelf_id, reading_ts);
