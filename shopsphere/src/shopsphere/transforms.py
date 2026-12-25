# src/shopsphere/transforms.py (Section 18.4)
from pyspark.sql import DataFrame, functions as F

def add_order_value(df: DataFrame) -> DataFrame:
    return df.withColumn("order_value", F.col("quantity") * F.col("unit_price"))
