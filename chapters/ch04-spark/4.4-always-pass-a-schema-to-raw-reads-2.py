# Databricks for Data Engineers | Section 4.4 Reading and Writing Data | Always pass a schema to raw reads

customers = (spark.read
             .schema("customer_id STRING, first_name STRING, last_name STRING, email STRING, "
                     "city STRING, region STRING, loyalty_tier STRING, export_date DATE")
             .option("header", "true")
             .option("recursiveFileLookup", "true")
             .csv(f"{BASE}/crm/"))
