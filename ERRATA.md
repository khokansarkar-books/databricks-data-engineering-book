# Errata and differences from the book

This repository goes with the January 2027 edition of *Databricks for Data Engineers*.
The files in `chapters/` are exactly as printed. The project in `shopsphere/` is assembled
from those listings, with the changes below so that it deploys as one bundle.

## Issues in the printed listings

| Section | Listing | Issue | In `shopsphere/` |
| --- | --- | --- | --- |
| 12.4, 13.4, 20.4 | SCD Type 2 query, `fact_sales`, `orders_freshness` alert | These read `silver.orders.order_ts`, but `silver.orders` is built with AUTO CDC from the change events (12.5, 15.4), so it has `event_ts` (the latest event), not `order_ts` | A small materialized view, `silver.order_placed`, gives each order's first event time as `order_ts`; `fact_sales` joins it. The freshness alert uses `max(event_ts)` |
| 20.4 | `daily_orders_volume` alert | Uses `sale_date` and `order_count`; `gold.daily_sales` (13.4) has `order_date` and `orders`. The book says to adjust the names | Column names adjusted |
| 12.5 | `customers_apply` flow | `COLUMNS * EXCEPT` leaves out `_rescued_data`, which `read_files` adds | `_rescued_data` added to the list |
| 8.3, 8.4 | Row filter and email mask | Applied to `prod.silver.customers`; in the pipeline the customer table is `silver.customers_history` | Applied to `silver.customers_history` in `setup/03_row_filter_and_mask.sql` |
| 21.4 | Store assistant app | Reads `store_name` from `gold.store_performance`, which the book lists (23.1) but does not print | `store_performance` built with a `store_name` column |
| 18.2, 18.3 | `databricks.yml` | Workspace hosts are example addresses | Hosts commented out: set them, or use a CLI profile |

## Changes to make the project deploy

- **One pipeline for everything.** The book builds some bronze tables by hand first (Chapters 5, 10 and 11) and later replaces them with pipeline tables. Here all six bronze tables are in `src/pipelines/01_bronze.sql`, as in the capstone (23.1). The CRM files are read with `read_files` instead of `COPY INTO`, so AUTO CDC can stream from them.
- **No hard-coded catalog.** Pipeline SQL uses schema names only (`bronze.`, `silver.`, `gold.`); the catalog comes from the bundle target, and the landing path from the pipeline setting `landing_path`.
- **Sample-data generator** runs as a notebook (widgets, as printed) or locally with `--days` and `--base`. It refuses catalogs ending in `prod`. The data is unchanged.
- **Unit test** (18.4) uses Databricks Connect when you are logged in, and falls back to local Spark otherwise.
- **GitHub Actions workflow** (18.5) is in `shopsphere/.github/workflows/`. GitHub only runs workflows from a repository's root, so copy `shopsphere/` into its own repository to use it. This repository's own `.github/workflows/unit-tests.yml` runs the unit tests on every pull request.

## Added to complete the project

The book describes these but does not print them in full:

- Silver `shelf_readings`, `products` and `stores`; gold `dim_product`, `dim_store`, `dim_date`, `store_performance` and `customer_ltv` (13.2 and 23.1)
- A `quarantine_reason` column on `silver.orders_quarantine` (capstone M3)
- Job notebooks `alert_data_team.py` and `export_store.py` (17.2, 17.3)
- The `shopsphere_integration_test` job, staging only (18.5), with `check_expected_counts.py`
- The `shopsphere_sample_data` job that drops new files at 05:00 (23.3), paused by default
- dbt `sources.yml`, `stg_sales.sql` and a custom test (16.4)
- Setup SQL for catalogs, grants, row filter, mask and comments (Chapters 3, 7 and 8)

## Not included in `shopsphere/`

Their listings are in `chapters/`:

- Lakeflow Connect PostgreSQL ingestion (12.3) and Lakehouse Federation (9.3): they need a real database
- Kafka streams and the real-time low-stock alert (Chapter 14): they need a Kafka cluster
- Zerobus Ingest (12.6), metric views (7.3), Delta Sharing (9.1, 21.6), Lakebase (21.5) and AI functions (22.4)
- Dashboards and the Genie agent (Chapter 21): they are built in the workspace UI

## What has been tested

- The generator writes the volumes in section 3.6 for `days = 3`: 3,000 customer rows, 1,950 order events, 14,400 clicks and 28,800 sensor readings. Runs are repeatable.
- The silver and gold logic, run as a batch on open-source Apache Spark 4.0 over the same files, gives the counts in `shopsphere/tests/pipeline/expected_counts.sql`. The gold SQL in `03_gold.sql` runs as written.
- The unit tests pass.

The project has **not yet been deployed to a Databricks workspace**. Streaming tables, AUTO CDC, expectations, the bundle, the jobs, the dbt task, the governance SQL and the app still need that check.
