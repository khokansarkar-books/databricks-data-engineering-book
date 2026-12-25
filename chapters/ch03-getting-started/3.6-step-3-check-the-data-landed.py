# Databricks for Data Engineers | Section 3.6 Setting Up ShopSphere | Step 3: Check the data landed

BASE = "/Volumes/dev/raw/landing"
display(dbutils.fs.ls(BASE))

orders = (spark.read.option("recursiveFileLookup", "true")
          .json(f"{BASE}/orders/"))
display(orders.groupBy("op", "status").count())
