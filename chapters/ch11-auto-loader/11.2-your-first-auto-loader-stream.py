# Databricks for Data Engineers | Section 11.2 Your First Auto Loader Stream

from pyspark.sql import functions as F

BASE = "/Volumes/dev/raw/landing"
CHK = "/Volumes/dev/raw/checkpoints/clicks"

(spark.readStream
    .format("cloudFiles")
    .option("cloudFiles.format", "json")
    .option("cloudFiles.schemaLocation", f"{CHK}/_schema")
    .option("cloudFiles.inferColumnTypes", "true")
    .option("cloudFiles.schemaHints", "customer_id STRING, event_ts TIMESTAMP")
    .load(f"{BASE}/clickstream/")
    .withColumn("_ingested_at", F.current_timestamp())
    .withColumn("_source_file", F.col("_metadata.file_path"))
 .writeStream
    .option("checkpointLocation", CHK)
    .trigger(availableNow=True)
    .toTable("dev.bronze.clicks"))
