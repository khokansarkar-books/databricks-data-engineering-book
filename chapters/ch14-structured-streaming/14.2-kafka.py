# Databricks for Data Engineers | Section 14.2 Reading from Kafka and Delta Tables | Kafka

from pyspark.sql import functions as F

reading_schema = "shelf_id STRING, store_id STRING, product_id STRING, stock_level INT, temperature_c DOUBLE, reading_ts TIMESTAMP"

raw = (spark.readStream
    .format("kafka")
    .option("kafka.bootstrap.servers", "broker-1.shopsphere.internal:9093")
    .option("subscribe", "shelf-readings")
    .option("startingOffsets", "earliest")
    .load())

readings = (raw
    .select(F.from_json(F.col("value").cast("string"), reading_schema).alias("r"),
            F.col("timestamp").alias("kafka_ts"))
    .select("r.*", "kafka_ts"))
