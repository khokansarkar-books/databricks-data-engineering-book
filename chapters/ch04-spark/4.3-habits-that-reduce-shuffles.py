# Databricks for Data Engineers | Section 4.3 Partitions and Shuffles | Habits that reduce shuffles

from pyspark.sql.functions import broadcast

stores = spark.read.csv(f"{BASE}/reference/stores.csv", header=True)
orders_with_city = orders.join(broadcast(stores), "store_id")   # no shuffle of orders
