-- Databricks for Data Engineers | Section 6.2 Partitioning, and Why to Use It Rarely

ALTER TABLE legacy_orders REPLACE PARTITIONED BY WITH CLUSTER BY AUTO;
