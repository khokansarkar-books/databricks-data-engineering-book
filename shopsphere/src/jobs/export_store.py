# Databricks notebook source
# export_store (Section 17.3): writes one store's daily sales as CSV to a volume.
dbutils.widgets.text("catalog", "dev")
dbutils.widgets.text("store_id", "S001")
catalog = dbutils.widgets.get("catalog")
store_id = dbutils.widgets.get("store_id")

spark.sql(f"CREATE VOLUME IF NOT EXISTS {catalog}.raw.exports COMMENT 'Per-store exports'")

sales = spark.sql(f"""
  SELECT order_date, count(*) AS orders, round(sum(revenue), 2) AS revenue
  FROM {catalog}.gold.fact_sales
  WHERE store_id = :store_id
  GROUP BY order_date ORDER BY order_date
""", args={"store_id": store_id})

(sales.coalesce(1).write.mode("overwrite").option("header", "true")
      .csv(f"/Volumes/{catalog}/raw/exports/{store_id}"))
print(f"Exported {sales.count()} days for {store_id}")
