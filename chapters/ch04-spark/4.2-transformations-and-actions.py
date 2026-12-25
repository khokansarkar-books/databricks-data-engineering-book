# Databricks for Data Engineers | Section 4.2 DataFrames and Lazy Evaluation | Transformations and actions

BASE = "/Volumes/dev/raw/landing"

clicks = spark.read.json(f"{BASE}/clickstream/", recursiveFileLookup=True)  # transformation
purchases = clicks.filter("event_type = 'purchase'")                           # transformation
by_device = purchases.groupBy("device").count()                                 # transformation

display(by_device)                                                              # action: now it runs
