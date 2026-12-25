# Databricks for Data Engineers | Section 4.4 Reading and Writing Data | Reading and writing tables

(orders.write
    .mode("append")                                      # or "overwrite"
    .saveAsTable("dev.bronze.orders_raw"))               # write a managed Delta table

orders_raw = spark.read.table("dev.bronze.orders_raw")  # read it back by name
