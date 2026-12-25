# Databricks notebook source
# Integration test (Section 18.5): after the generator (days = 3) and a full
# refresh of shopsphere_medallion, the tables must hold these counts.
# The numbers come from running the same logic on the same seeded data.
dbutils.widgets.text("catalog", "staging")
catalog = dbutils.widgets.get("catalog")

EXPECTED = {
    "bronze.orders_cdc": 1950,
    "bronze.customers": 3000,
    "bronze.clicks": 14400,
    "bronze.shelf_readings": 28800,
    "silver.orders_quarantine": 32,
    "silver.orders": 1476,
    "silver.customers_history": 1187,
    "silver.clicks": 14400,
    "gold.fact_sales": 1476,
    "gold.daily_sales": 15,
}
errors = []
for table, want in EXPECTED.items():
    got = spark.table(f"{catalog}.{table}").count()
    print(f"{table:28} expected {want:6}  got {got:6}")
    if got != want:
        errors.append(table)

revenue = spark.sql(f"SELECT round(sum(revenue), 2) FROM {catalog}.gold.fact_sales").first()[0]
print(f"gold.fact_sales revenue: {revenue}")
if abs(float(revenue) - 11606253.87) > 0.01:
    errors.append("gold.fact_sales revenue")

if errors:
    raise AssertionError(f"Unexpected results in: {', '.join(errors)}")
