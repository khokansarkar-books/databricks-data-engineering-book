# tests/unit/test_transforms.py (Section 18.4)
# The book runs this test on serverless compute through Databricks Connect.
# Without a Databricks login it falls back to a local Spark session, so it also
# runs on a laptop with "pip install pyspark pytest". See ERRATA.md.
from shopsphere.transforms import add_order_value

try:
    from databricks.connect import DatabricksSession
    spark = DatabricksSession.builder.serverless().getOrCreate()
except Exception:
    from pyspark.sql import SparkSession
    spark = SparkSession.builder.master("local[1]").getOrCreate()

def test_add_order_value():
    df = spark.createDataFrame([(2, 10.0), (0, 5.0)], "quantity INT, unit_price DOUBLE")
    result = [r.order_value for r in add_order_value(df).collect()]
    assert result == [20.0, 0.0]
