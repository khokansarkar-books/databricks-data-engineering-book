# Databricks for Data Engineers | Section 12.6 Push-Based Ingestion with Zerobus Ingest

# Outline only; see the Zerobus SDK documentation for setup and authentication.
# pip install databricks-zerobus-ingest-sdk
table_properties = TableProperties("prod.bronze.shelf_readings_live")
stream = sdk.create_stream(CLIENT_ID, CLIENT_SECRET, table_properties)
stream.ingest_record_offset({"shelf_id": "S001-SH07", "stock_level": 3,
                             "reading_ts": "2026-11-16T09:15:00"})
