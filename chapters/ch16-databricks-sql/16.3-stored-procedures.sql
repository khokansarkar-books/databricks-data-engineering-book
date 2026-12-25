-- Databricks for Data Engineers | Section 16.3 SQL Scripting, Functions and Procedures | Stored procedures

CREATE OR REPLACE PROCEDURE dev.gold.rebuild_snapshot(IN p_date DATE)
LANGUAGE SQL
SQL SECURITY INVOKER
AS BEGIN
  DELETE FROM dev.gold.daily_snapshot WHERE snapshot_date = p_date;
  INSERT INTO dev.gold.daily_snapshot
    SELECT p_date, count(*) FROM dev.silver.orders
    WHERE to_date(order_ts) <= p_date AND status = 'PLACED';
END;

CALL dev.gold.rebuild_snapshot(DATE '2026-11-02');
