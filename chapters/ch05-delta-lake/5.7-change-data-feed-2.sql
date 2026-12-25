-- Databricks for Data Engineers | Section 5.7 Change Data Feed

SELECT order_id, status, _change_type, _commit_version, _commit_timestamp
FROM table_changes('dev.silver.orders', 5)      -- all changes since version 5
ORDER BY _commit_version;
