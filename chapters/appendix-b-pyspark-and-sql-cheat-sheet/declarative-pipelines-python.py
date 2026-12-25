# Databricks for Data Engineers | Appendix B: PySpark and SQL Cheat Sheet | Declarative pipelines (Python)

from pyspark import pipelines as dp
from pyspark.sql import functions as F

@dp.table(comment="Raw clicks")
def clicks_raw():
    return spark.readStream.format("cloudFiles").option("cloudFiles.format", "json").load("/Volumes/prod/raw/landing/clickstream")

@dp.table
@dp.expect_or_drop("valid_user", "user_id IS NOT NULL")
def clicks_clean():
    return spark.readStream.table("clicks_raw").withColumn("event_ts", F.col("ts").cast("timestamp"))

@dp.materialized_view
def clicks_by_day():
    return spark.read.table("clicks_clean").groupBy(F.to_date("event_ts").alias("day")).count()
