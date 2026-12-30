<p align="center">
  <a href="https://www.amazon.com/dp/B0HRVF55LK"><img src="docs/images/cover.jpg" alt="Databricks for Data Engineers, January 2027 edition, by Khokan Sarkar" width="260"></a>
</p>

<h1 align="center">Databricks for Data Engineers</h1>

<p align="center"><b>From lakehouse foundations to production pipelines, AI-assisted engineering and serving</b><br>
Companion code for the book by <b>Khokan Sarkar</b> · January 2027 edition<br>
<i>The Databricks Data and AI Engineering Series</i></p>

<p align="center">
  <a href="https://www.amazon.com/dp/B0HRVF55LK"><b>Kindle edition on Amazon</b></a> &nbsp;·&nbsp;
  <a href="https://www.amazon.com/dp/B0HRVR3PV4"><b>Paperback on Amazon</b></a> &nbsp;·&nbsp;
  <a href="https://www.amazon.com/dp/B0HXLX7SXT"><b>Hardcover on Amazon</b></a>
</p>

---

## About the book

*Databricks for Data Engineers* teaches data engineering on Databricks as it works today, by building one complete lakehouse for ShopSphere, a fictional retailer with four data sources. Chapter by chapter you learn **Apache Spark** and **Delta Lake**, govern data with **Unity Catalog**, ingest it with **Auto Loader** and **Lakeflow Connect**, transform it with **Lakeflow Spark Declarative Pipelines** (formerly Delta Live Tables), orchestrate it with **Lakeflow Jobs**, and deploy, monitor and serve it with **Declarative Automation Bundles**, system tables, AI/BI, Genie and Databricks Apps.

This repository holds that lakehouse as a project you can deploy, plus every code listing from the book, named by section.

<p align="center">
  <img src="docs/images/shopsphere-lakehouse.png" alt="ShopSphere data flows from four sources through bronze, silver and gold to four consumers" width="820">
  <br><sub>Figure 1.5 from the book: the ShopSphere lakehouse you will build</sub>
</p>

### What you will build

- Incremental ingestion of CSV, JSON and sensor files with Auto Loader, plus an orders change feed
- Change data capture with AUTO CDC: orders as SCD Type 1, customers as SCD Type 2
- Data quality rules with expectations, and a quarantine table with a reason for each bad row
- A bronze, silver and gold medallion with a sales star schema and dashboard aggregates
- A daily job with a quality gate, dbt marts for marketing and per-store exports
- A bundle with dev, staging and prod targets, unit tests, an integration test and GitHub Actions
- Grants, a row filter and an email mask in Unity Catalog; cost, health and alert queries; a store assistant app

<p align="center">
  <img src="docs/images/shopsphere-medallion-pipeline.png" alt="The shopsphere_medallion pipeline graph: bronze, silver, gold model and gold aggregates" width="820">
  <br><sub>Figure 15.2: the shopsphere_medallion pipeline graph</sub>
</p>

<p align="center">
  <img src="docs/images/shopsphere-capstone-platform.png" alt="The complete ShopSphere platform: sources, bronze, silver, gold and serving, under Unity Catalog" width="820">
  <br><sub>Figure 23.1: the complete platform you build in the capstone</sub>
</p>

The book explains every step, the design choices behind it and the trade-offs, with 58 diagrams, review questions with answers in every chapter and a map to the Databricks Certified Data Engineer Associate and Professional exams. **[Get the Kindle edition](https://www.amazon.com/dp/B0HRVF55LK)**, **[the paperback](https://www.amazon.com/dp/B0HRVR3PV4)** or **[the hardcover](https://www.amazon.com/dp/B0HXLX7SXT)**.

## What is here

| Folder | Use it when you want to |
| --- | --- |
| [`shopsphere/`](shopsphere) | Run the finished project: sample data, the medallion pipeline, jobs, tests, governance, monitoring, dbt and the app |
| [`chapters/`](chapters) | Copy a listing while you read. All 146 listings, named by book section |
| [`ERRATA.md`](ERRATA.md) | See corrections, and where the project differs from the printed code |

## Before you start

- A Databricks workspace with Unity Catalog and serverless compute. Free Edition works for the pipeline and jobs; if you cannot create catalogs there, use the `workspace` catalog (section 3.6)
- A SQL warehouse named `wh_etl`, or its ID to pass to the bundle
- The [Databricks CLI](https://docs.databricks.com/dev-tools/cli/), signed in to your workspace

You do not need a database, Kafka or a SaaS app. Everything runs on generated sample files.

> Running this project uses billable compute on paid workspaces. In the `dev` target, schedules are paused and nothing runs until you start it.

## Run it

1. **Create the catalog, schemas and volumes.** In a SQL editor, open [`shopsphere/setup/01_catalog_and_landing.sql`](shopsphere/setup/01_catalog_and_landing.sql), set `catalog` to `dev` and run it.

2. **Set your workspace.** Sign in with `databricks auth login`, or set the `host` values in [`shopsphere/databricks.yml`](shopsphere/databricks.yml).

3. **Deploy.**

   ```bash
   cd shopsphere
   databricks bundle validate -t dev
   databricks bundle deploy -t dev
   ```

   If you have no warehouse named `wh_etl`, add `--var etl_warehouse_id=<your-warehouse-id>` to both commands.

4. **Load three days of data and run the pipeline.**

   ```bash
   databricks bundle run -t dev shopsphere_sample_data --params days=3
   databricks bundle run -t dev shopsphere_medallion
   ```

5. **Check the result.** Run [`tests/pipeline/expected_counts.sql`](shopsphere/tests/pipeline/expected_counts.sql) with `catalog` set to `dev`. Every `actual` should equal `expected`.

| Table | Expected rows |
| --- | --- |
| `bronze.orders_cdc` | 1,950 |
| `silver.orders_quarantine` | 32 |
| `silver.orders` | 1,476 |
| `silver.customers_history` | 1,187 |
| `gold.fact_sales` | 1,476 |
| `gold.daily_sales` | 15 |

## Go further

- **Daily job:** `databricks bundle run -t dev shopsphere_daily` runs the pipeline, the quality gate, the dbt marts and the store exports (Chapter 17).
- **Governance:** run [`setup/02_grants.sql`](shopsphere/setup/02_grants.sql), [`03_row_filter_and_mask.sql`](shopsphere/setup/03_row_filter_and_mask.sql) and [`04_comments_and_tags.sql`](shopsphere/setup/04_comments_and_tags.sql) on your `prod` catalog after you create the groups (Chapters 7 and 8).
- **Monitoring:** the cost, health and alert queries and the runbook are in [`monitoring/`](shopsphere/monitoring) (Chapters 19 and 20).
- **CI/CD:** the GitHub Actions workflow is in [`shopsphere/.github/workflows/`](shopsphere/.github/workflows/shopsphere.yml). It runs only when `shopsphere/` is the root of its own repository. The `staging` target adds the `shopsphere_integration_test` job (Chapter 18).
- **App:** the store assistant is in [`app/`](shopsphere/app). Create it as a Databricks App with a SQL warehouse resource named `sql-warehouse` (section 21.4).
- **Unit tests:** `cd shopsphere && pip install pyspark pytest && pytest`. No Databricks connection is needed.
- **Capstone:** Chapter 23 walks you through building all of this yourself, milestone by milestone.

## Clean up

```bash
databricks bundle destroy -t dev
```

Then, if you created the catalog only for this book, run `DROP CATALOG dev CASCADE`. This permanently deletes everything in it.

## Questions and corrections

Databricks changes quickly. If something does not work, open an issue with the section number, the error message and your cloud (AWS, Azure or Google Cloud).

## Enjoying the book?

If this book or its code helped you, please consider leaving a short, honest review on Amazon. Reviews help other engineers find the book and help keep the series up to date.

**[Write a review on Amazon](https://www.amazon.com/review/create-review?asin=B0HRVF55LK)** · ⭐ Star this repository on GitHub

## On the website

- [Posts from this book](https://khokansarkar-books.github.io/books/databricks-data-engineering/#posts): short, practical fixes for real problems

## Also in The Databricks Data and AI Engineering Series

- *Mastering Databricks Unity Catalog*
- *Mastering Databricks Lakeflow* ([companion code](https://github.com/khokansarkar-books/databricks-lakeflow-book))
- *Mastering Databricks Lakebase*
- *Building AI Agents on Databricks*
- *Building Production Agentic Solutions on Databricks*
- *The Data Architect's Guide to Databricks*
- *Databricks AI/BI and Advanced Analytics*
- *Databricks Genie & Ontology*

[See all books by Khokan Sarkar on Amazon](https://www.amazon.com/s?k=Khokan+Sarkar+Databricks)

## Licence

The code is under the [MIT Licence](LICENSE). The licence covers the code only: the text, diagrams and cover of the book, including the images in [`docs/images`](docs/images), are © Khokan Sarkar, all rights reserved.

Databricks, Delta Lake, Unity Catalog and Lakeflow are trademarks of Databricks, Inc. This is an independent project, not affiliated with or endorsed by Databricks.
