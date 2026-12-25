# Databricks for Data Engineers | Section 15.3 Expectations: Data Quality Rules

from pyspark import pipelines as dp

@dp.table
@dp.expect_or_drop("positive_quantity", "quantity > 0")
@dp.expect("known_status", "status IN ('PLACED', 'SHIPPED', 'CANCELLED')")
@dp.expect_or_fail("has_order_id", "order_id IS NOT NULL")
def orders_valid():
    return spark.readStream.table("orders_cdc")
