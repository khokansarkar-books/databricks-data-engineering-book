# Databricks for Data Engineers | Section 4.5 Essential Transformations, in PySpark and SQL | Select, filter and derive columns

from pyspark.sql import functions as F

new_orders = (orders
    .filter((F.col("op") == "INSERT") & (F.col("quantity") > 0))
    .withColumn("order_value", F.col("quantity") * F.col("unit_price"))
    .withColumn("order_date", F.to_date("event_ts"))
    .select("order_id", "customer_id", "store_id", "order_date", "order_value"))
