# Databricks for Data Engineers | Section 14.6 Real-Time Mode and Low-Stock Alerts | ShopSphere's low-stock alert [Full platform]

alerts = (readings                                  # the Kafka stream from Section 14.2
    .filter("stock_level < 5")
    .select(F.col("shelf_id").alias("key"),
            F.to_json(F.struct("shelf_id", "store_id", "product_id",
                               "stock_level", "reading_ts")).alias("value")))

(alerts.writeStream
    .format("kafka")
    .option("kafka.bootstrap.servers", "broker-1.shopsphere.internal:9093")
    .option("topic", "low-stock-alerts")
    .option("checkpointLocation", "/Volumes/prod/raw/checkpoints/low_stock_alerts")
    .outputMode("update")
    .trigger(realTime="5 minutes")
    .start())
