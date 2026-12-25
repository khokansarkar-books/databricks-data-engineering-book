# Databricks for Data Engineers | Section 14.4 Stateful Operations: Deduplication and Joins | Stream-static joins

products = spark.read.table("dev.silver.products")
enriched = unique_clicks.join(products, "product_id", "left")
