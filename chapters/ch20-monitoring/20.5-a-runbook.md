<!-- Databricks for Data Engineers | Section 20.5 Runbooks and Incident Response | A runbook -->

# Runbook: daily_orders_volume alert

**What it means:** Yesterday's orders in gold are below 60% of the 4-week average.

**Check:**
1. Bronze: compare SELECT count(*) FROM prod.bronze.orders_cdc for yesterday with the same weekday last week.
2. Source: ask #orders-platform whether the order service had an outage.
3. Quarantine: check prod.silver.orders_quarantine for a spike in rejected rows.

**Mitigate:**
- Post the dashboard warning (template in /docs/comms.md).
- Pause the finance_export job if the numbers are still wrong at 10:00.

**Fix:**
- If the source resent data: run a repair or backfill of shopsphere_daily for that date.
- If rows were quarantined by a wrong rule: fix the expectation, deploy, and refresh the affected tables.

**Owner:** Data platform on-call
