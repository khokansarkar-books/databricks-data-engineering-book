# Databricks for Data Engineers | Section 18.4 Testing Data Code | Make code testable

# src/shopsphere/transforms.py
from pyspark.sql import DataFrame, functions as F

def add_order_value(df: DataFrame) -> DataFrame:
    return df.withColumn("order_value", F.col("quantity") * F.col("unit_price"))
