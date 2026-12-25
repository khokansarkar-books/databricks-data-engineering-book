# Databricks for Data Engineers | Section 14.3 Event Time, Windows and Watermarks | Windows

clicks_per_window = (clicks
    .groupBy(F.window("event_ts", "10 minutes"), "event_type")
    .count())
