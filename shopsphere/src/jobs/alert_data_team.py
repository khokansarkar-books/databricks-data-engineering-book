# Databricks notebook source
# alert_data_team (Section 17.2): runs when the quality gate fails.
# It fails on purpose, so the job's failure notification reaches the team.
# Replace the raise with a post to your team channel if you prefer.
dbutils.widgets.text("dropped_pct", "")
dropped_pct = dbutils.widgets.get("dropped_pct")

message = (f"ShopSphere quality gate failed: {dropped_pct}% of today's order events "
           "were dropped (limit 2%). Check silver.orders_quarantine and the runbook.")
print(message)
raise RuntimeError(message)
