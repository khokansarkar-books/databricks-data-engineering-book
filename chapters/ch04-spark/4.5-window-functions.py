# Databricks for Data Engineers | Section 4.5 Essential Transformations, in PySpark and SQL | Window functions

from pyspark.sql.window import Window

w = Window.partitionBy("order_id").orderBy(F.col("event_ts").desc())
latest = (orders
    .withColumn("rn", F.row_number().over(w))
    .filter("rn = 1")
    .drop("rn"))
