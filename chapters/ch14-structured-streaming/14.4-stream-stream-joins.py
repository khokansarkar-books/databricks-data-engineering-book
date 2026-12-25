# Databricks for Data Engineers | Section 14.4 Stateful Operations: Deduplication and Joins | Stream-stream joins

carts = (unique_clicks.filter("event_type = 'add_to_cart'")
         .withWatermark("event_ts", "30 minutes")
         .select("session_id", "product_id", F.col("event_ts").alias("cart_ts"))
         .alias("carts"))

buys = (unique_clicks.filter("event_type = 'purchase'")
        .withWatermark("event_ts", "30 minutes")
        .select("session_id", "product_id", F.col("event_ts").alias("buy_ts"))
        .alias("buys"))

conversions = carts.join(buys, F.expr("""
    carts.session_id = buys.session_id AND
    carts.product_id = buys.product_id AND
    buy_ts BETWEEN cart_ts AND cart_ts + INTERVAL 1 HOUR"""))
