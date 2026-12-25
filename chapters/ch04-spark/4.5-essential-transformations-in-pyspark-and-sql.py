# Databricks for Data Engineers | Section 4.5 Essential Transformations, in PySpark and SQL

orders.createOrReplaceTempView("orders")
customers.createOrReplaceTempView("customers")
spark.read.csv(f"{BASE}/reference/stores.csv", header=True, inferSchema=True) \
     .createOrReplaceTempView("stores")
