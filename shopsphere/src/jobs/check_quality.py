# Databricks notebook source
# check_quality (Section 17.3): counts dropped order events and sets task values.
dbutils.widgets.text("catalog", "dev")
catalog = dbutils.widgets.get("catalog")

dropped = spark.sql(f"""
  SELECT coalesce(sum(details:flow_progress:data_quality:dropped_records::BIGINT), 0)
  FROM event_log(TABLE({catalog}.silver.orders_valid))
  WHERE event_type = 'flow_progress' AND timestamp >= current_date()
""").first()[0]

total = spark.table(f"{catalog}.bronze.orders_cdc").where("_ingested_at >= current_date()").count()
quality_ok = total > 0 and dropped / total < 0.02          # under 2% dropped

dbutils.jobs.taskValues.set(key="quality_ok", value=quality_ok)
dbutils.jobs.taskValues.set(key="dropped_pct", value=round(100 * dropped / max(total, 1), 2))
print(f"{total} order events today, {dropped} dropped, quality_ok={quality_ok}")
