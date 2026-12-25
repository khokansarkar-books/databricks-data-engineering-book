# Databricks for Data Engineers | Section 18.4 Testing Data Code | Unit tests with pytest and Databricks Connect

# tests/unit/test_transforms.py
from databricks.connect import DatabricksSession
from shopsphere.transforms import add_order_value

spark = DatabricksSession.builder.serverless().getOrCreate()

def test_add_order_value():
    df = spark.createDataFrame([(2, 10.0), (0, 5.0)], "quantity INT, unit_price DOUBLE")
    result = [r.order_value for r in add_order_value(df).collect()]
    assert result == [20.0, 0.0]
