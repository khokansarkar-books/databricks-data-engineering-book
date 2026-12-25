# Databricks for Data Engineers | Section 14.3 Event Time, Windows and Watermarks | Watermarks: when to stop waiting

clicks_per_window = (clicks
    .withWatermark("event_ts", "30 minutes")
    .groupBy(F.window("event_ts", "10 minutes"), "event_type")
    .count())
