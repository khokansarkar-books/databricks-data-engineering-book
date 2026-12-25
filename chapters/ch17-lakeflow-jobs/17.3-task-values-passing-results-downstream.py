# Databricks for Data Engineers | Section 17.3 Control Flow | Task values: passing results downstream

dropped = spark.sql("""
  SELECT coalesce(sum(details:flow_progress:data_quality:dropped_records::BIGINT), 0)
  FROM event_log(TABLE(prod.silver.orders_valid))
  WHERE event_type = 'flow_progress' AND timestamp >= current_date()
""").first()[0]

total = spark.table("prod.bronze.orders_cdc").where("_ingested_at >= current_date()").count()
quality_ok = total > 0 and dropped / total < 0.02          # under 2% dropped

dbutils.jobs.taskValues.set(key="quality_ok", value=quality_ok)
dbutils.jobs.taskValues.set(key="dropped_pct", value=round(100 * dropped / max(total, 1), 2))
