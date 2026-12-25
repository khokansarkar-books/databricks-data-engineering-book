-- Databricks for Data Engineers | Section 6.2 Partitioning, and Why to Use It Rarely | Fragment: part of a larger file, not runnable on its own

CREATE TABLE legacy_orders (...) PARTITIONED BY (order_date);
