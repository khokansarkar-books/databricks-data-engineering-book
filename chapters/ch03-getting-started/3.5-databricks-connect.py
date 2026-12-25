# Databricks for Data Engineers | Section 3.5 Local Tooling: CLI, VS Code and Databricks Connect | Databricks Connect

from databricks.connect import DatabricksSession

spark = DatabricksSession.builder.profile("shopsphere-dev").serverless().getOrCreate()
spark.read.table("samples.nyctaxi.trips").limit(5).show()
