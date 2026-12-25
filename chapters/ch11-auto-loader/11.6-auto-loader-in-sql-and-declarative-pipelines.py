# Databricks for Data Engineers | Section 11.6 Auto Loader in SQL and Declarative Pipelines

from pyspark import pipelines as dp
from pyspark.sql import functions as F

@dp.table(name="clicks", comment="Raw click events")
def clicks():
    return (spark.readStream.format("cloudFiles")
            .option("cloudFiles.format", "json")
            .option("cloudFiles.schemaHints", "customer_id STRING, event_ts TIMESTAMP")
            .load("/Volumes/dev/raw/landing/clickstream/")
            .withColumn("_ingested_at", F.current_timestamp()))
