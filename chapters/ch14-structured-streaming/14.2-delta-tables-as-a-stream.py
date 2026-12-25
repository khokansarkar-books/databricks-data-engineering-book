# Databricks for Data Engineers | Section 14.2 Reading from Kafka and Delta Tables | Delta tables as a stream

clicks = spark.readStream.table("dev.bronze.clicks")
