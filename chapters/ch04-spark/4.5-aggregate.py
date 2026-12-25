# Databricks for Data Engineers | Section 4.5 Essential Transformations, in PySpark and SQL | Aggregate

daily_sales = (new_orders
    .groupBy("order_date", "store_id")
    .agg(F.count("*").alias("orders"),
         F.round(F.sum("order_value"), 2).alias("revenue")))
