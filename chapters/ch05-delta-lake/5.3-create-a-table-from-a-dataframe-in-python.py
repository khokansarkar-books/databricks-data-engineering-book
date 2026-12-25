# Databricks for Data Engineers | Section 5.3 Creating and Writing Tables | Create a table from a DataFrame, in Python

from pyspark.sql import functions as F

(orders                                            # the DataFrame read with a schema in Section 4.4
    .withColumn("_ingested_at", F.current_timestamp())
    .withColumn("_source_file", F.col("_metadata.file_path"))
    .write
    .mode("overwrite")
    .saveAsTable("dev.bronze.orders_cdc"))
