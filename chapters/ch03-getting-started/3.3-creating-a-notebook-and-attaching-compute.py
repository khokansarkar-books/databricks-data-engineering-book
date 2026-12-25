# Databricks for Data Engineers | Section 3.3 Notebooks | Creating a notebook and attaching compute

df = spark.read.table("samples.nyctaxi.trips")
display(df.limit(10))
