# Databricks for Data Engineers | Section 3.3 Notebooks | Widgets: parameters for notebooks

dbutils.widgets.text("catalog", "dev")
catalog = dbutils.widgets.get("catalog")
spark.sql(f"USE CATALOG {catalog}")
