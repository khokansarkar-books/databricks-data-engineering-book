# Databricks for Data Engineers | Section 14.5 Writing Streams | foreachBatch: any logic per micro-batch

def upsert_window_counts(batch_df, batch_id):
    batch_df.createOrReplaceTempView("updates")
    batch_df.sparkSession.sql("""
        MERGE INTO dev.gold.clicks_per_window t
        USING updates s
        ON t.window_start = s.window.start AND t.event_type = s.event_type
        WHEN MATCHED THEN UPDATE SET t.clicks = s.count
        WHEN NOT MATCHED THEN INSERT (window_start, event_type, clicks)
          VALUES (s.window.start, s.event_type, s.count)
    """)

(clicks_per_window.writeStream
    .outputMode("update")
    .foreachBatch(upsert_window_counts)
    .option("checkpointLocation", "/Volumes/dev/raw/checkpoints/clicks_per_window")
    .trigger(availableNow=True)
    .start())
