-- Databricks for Data Engineers | Section 16.3 SQL Scripting, Functions and Procedures | SQL scripting

BEGIN
  DECLARE d DATE DEFAULT DATE '2026-11-01';
  WHILE d <= DATE '2026-11-03' DO
    DELETE FROM dev.gold.daily_snapshot WHERE snapshot_date = d;
    INSERT INTO dev.gold.daily_snapshot
      SELECT d AS snapshot_date, count(*) AS open_orders
      FROM dev.silver.orders
      WHERE to_date(order_ts) <= d AND status = 'PLACED';
    SET d = d + INTERVAL 1 DAY;
  END WHILE;
END;
