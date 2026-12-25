# Databricks for Data Engineers | Section 4.4 Reading and Writing Data | Always pass a schema to raw reads

from pyspark.sql.types import (StructType, StructField, StringType,
                               LongType, IntegerType, DoubleType, TimestampType)

BASE = "/Volumes/dev/raw/landing"

orders_schema = StructType([
    StructField("op", StringType()),
    StructField("order_id", LongType()),
    StructField("customer_id", StringType()),
    StructField("store_id", StringType()),
    StructField("product_id", StringType()),
    StructField("quantity", IntegerType()),
    StructField("unit_price", DoubleType()),
    StructField("status", StringType()),
    StructField("event_ts", TimestampType()),
])

orders = (spark.read
          .schema(orders_schema)
          .option("recursiveFileLookup", "true")
          .json(f"{BASE}/orders/"))
