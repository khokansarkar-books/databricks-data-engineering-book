# Databricks for Data Engineers | Section 5.5 Schema Enforcement, Evolution and Type Widening | Evolution: when you choose to accept new columns

(new_customers.write
    .mode("append")
    .option("mergeSchema", "true")      # add any new columns to the table
    .saveAsTable("dev.bronze.customers"))
