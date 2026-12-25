# Databricks for Data Engineers | Section 5.4 MERGE: Applying Changes | MERGE in Python

from delta.tables import DeltaTable

target = DeltaTable.forName(spark, "dev.silver.orders")
(target.alias("t")
    .merge(latest_orders.alias("s"), "t.order_id = s.order_id")
    .whenMatchedUpdate(condition="s.updated_at > t.updated_at",
                       set={"status": "s.status", "updated_at": "s.updated_at"})
    .whenNotMatchedInsertAll()
    .execute())
