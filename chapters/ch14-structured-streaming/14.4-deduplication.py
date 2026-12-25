# Databricks for Data Engineers | Section 14.4 Stateful Operations: Deduplication and Joins | Deduplication

unique_clicks = (clicks
    .withWatermark("event_ts", "30 minutes")
    .dropDuplicatesWithinWatermark(["event_id"]))
