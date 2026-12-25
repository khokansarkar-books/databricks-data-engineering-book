# Databricks for Data Engineers | Section 4.5 Essential Transformations, in PySpark and SQL | Join

stores = spark.table("stores")
sales_by_city = daily_sales.join(stores, "store_id", "left")

daily_sales.createOrReplaceTempView("daily_sales")   # make it available to SQL too
