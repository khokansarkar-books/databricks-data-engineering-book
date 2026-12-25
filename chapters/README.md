# Listings by chapter

Every code listing in the book, as printed, one file per listing. Each file starts with a comment naming its section.

- **Listing**: code as printed. Most listings build on objects created earlier in the same chapter, so run them in order, in a notebook or the SQL editor.
- **Fragment**: part of a larger file or statement. It does not run on its own.
- **Folder layout**: a project tree from the book, for reference.

Listings use the `dev` and `prod` catalogs, as the book does. For code you can deploy, use the assembled project in [`shopsphere/`](../shopsphere).

Chapter 1 has no listings. Chapter 23 (the capstone) is the assembled project itself.

## Chapter 2: Inside the Databricks Platform

| Section | File | Type |
| --- | --- | --- |
| 2.5 | [`2.5-volumes.txt`](ch02-platform/2.5-volumes.txt) | Folder layout |
| 2.6 | [`2.6-seeing-where-the-money-goes.sql`](ch02-platform/2.6-seeing-where-the-money-goes.sql) | Listing |

## Chapter 3: Getting Started: Workspace, Notebooks and Tooling

| Section | File | Type |
| --- | --- | --- |
| 3.3 | [`3.3-creating-a-notebook-and-attaching-compute.py`](ch03-getting-started/3.3-creating-a-notebook-and-attaching-compute.py) | Listing |
| 3.3 | [`3.3-widgets-parameters-for-notebooks.py`](ch03-getting-started/3.3-widgets-parameters-for-notebooks.py) | Listing |
| 3.4 | [`3.4-repository-layout.txt`](ch03-getting-started/3.4-repository-layout.txt) | Folder layout |
| 3.5 | [`3.5-the-databricks-cli.sh`](ch03-getting-started/3.5-the-databricks-cli.sh) | Listing |
| 3.5 | [`3.5-the-databricks-cli-2.sh`](ch03-getting-started/3.5-the-databricks-cli-2.sh) | Listing |
| 3.5 | [`3.5-databricks-connect.py`](ch03-getting-started/3.5-databricks-connect.py) | Listing |
| 3.6 | [`3.6-step-1-create-the-catalog-schemas-and-volume.sql`](ch03-getting-started/3.6-step-1-create-the-catalog-schemas-and-volume.sql) | Listing |
| 3.6 | [`3.6-step-2-generate-the-sample-data.py`](ch03-getting-started/3.6-step-2-generate-the-sample-data.py) | Listing |
| 3.6 | [`3.6-step-3-check-the-data-landed.py`](ch03-getting-started/3.6-step-3-check-the-data-landed.py) | Listing |

## Chapter 4: Apache Spark Essentials for Engineers

| Section | File | Type |
| --- | --- | --- |
| 4.2 | [`4.2-transformations-and-actions.py`](ch04-spark/4.2-transformations-and-actions.py) | Listing |
| 4.3 | [`4.3-habits-that-reduce-shuffles.py`](ch04-spark/4.3-habits-that-reduce-shuffles.py) | Listing |
| 4.4 | [`4.4-always-pass-a-schema-to-raw-reads.py`](ch04-spark/4.4-always-pass-a-schema-to-raw-reads.py) | Listing |
| 4.4 | [`4.4-always-pass-a-schema-to-raw-reads-2.py`](ch04-spark/4.4-always-pass-a-schema-to-raw-reads-2.py) | Listing |
| 4.4 | [`4.4-reading-and-writing-tables.py`](ch04-spark/4.4-reading-and-writing-tables.py) | Listing |
| 4.5 | [`4.5-essential-transformations-in-pyspark-and-sql.py`](ch04-spark/4.5-essential-transformations-in-pyspark-and-sql.py) | Listing |
| 4.5 | [`4.5-select-filter-and-derive-columns.py`](ch04-spark/4.5-select-filter-and-derive-columns.py) | Listing |
| 4.5 | [`4.5-select-filter-and-derive-columns.sql`](ch04-spark/4.5-select-filter-and-derive-columns.sql) | Listing |
| 4.5 | [`4.5-aggregate.py`](ch04-spark/4.5-aggregate.py) | Listing |
| 4.5 | [`4.5-aggregate.sql`](ch04-spark/4.5-aggregate.sql) | Listing |
| 4.5 | [`4.5-join.py`](ch04-spark/4.5-join.py) | Listing |
| 4.5 | [`4.5-join.sql`](ch04-spark/4.5-join.sql) | Listing |
| 4.5 | [`4.5-window-functions.py`](ch04-spark/4.5-window-functions.py) | Listing |
| 4.5 | [`4.5-window-functions.sql`](ch04-spark/4.5-window-functions.sql) | Listing |
| 4.6 | [`4.6-1-ansi-sql-mode-is-on-by-default.sql`](ch04-spark/4.6-1-ansi-sql-mode-is-on-by-default.sql) | Listing |
| 4.6 | [`4.6-2-the-variant-type-for-semi-structured-data.sql`](ch04-spark/4.6-2-the-variant-type-for-semi-structured-data.sql) | Listing |
| 4.6 | [`4.6-3-sql-pipe-syntax.sql`](ch04-spark/4.6-3-sql-pipe-syntax.sql) | Listing |
| 4.7 | [`4.7-explain.py`](ch04-spark/4.7-explain.py) | Listing |

## Chapter 5: Delta Lake Deep Dive

| Section | File | Type |
| --- | --- | --- |
| 5.1 | [`5.1-inside-a-delta-table.txt`](ch05-delta-lake/5.1-inside-a-delta-table.txt) | Folder layout |
| 5.3 | [`5.3-create-a-table-from-files-in-sql.sql`](ch05-delta-lake/5.3-create-a-table-from-files-in-sql.sql) | Listing |
| 5.3 | [`5.3-create-a-table-from-a-dataframe-in-python.py`](ch05-delta-lake/5.3-create-a-table-from-a-dataframe-in-python.py) | Listing |
| 5.3 | [`5.3-define-the-schema-up-front-for-silver-and-gold.sql`](ch05-delta-lake/5.3-define-the-schema-up-front-for-silver-and-gold.sql) | Listing |
| 5.4 | [`5.4-the-merge-statement.sql`](ch05-delta-lake/5.4-the-merge-statement.sql) | Listing |
| 5.4 | [`5.4-merge-in-python.py`](ch05-delta-lake/5.4-merge-in-python.py) | Listing |
| 5.5 | [`5.5-evolution-when-you-choose-to-accept-new-columns.py`](ch05-delta-lake/5.5-evolution-when-you-choose-to-accept-new-columns.py) | Listing |
| 5.5 | [`5.5-changing-a-columns-type-type-widening.sql`](ch05-delta-lake/5.5-changing-a-columns-type-type-widening.sql) | Listing |
| 5.5 | [`5.5-renaming-and-dropping-columns.sql`](ch05-delta-lake/5.5-renaming-and-dropping-columns.sql) | Listing |
| 5.6 | [`5.6-see-what-happened.sql`](ch05-delta-lake/5.6-see-what-happened.sql) | Listing |
| 5.6 | [`5.6-query-an-old-version.sql`](ch05-delta-lake/5.6-query-an-old-version.sql) | Listing |
| 5.6 | [`5.6-query-an-old-version-2.sql`](ch05-delta-lake/5.6-query-an-old-version-2.sql) | Listing |
| 5.6 | [`5.6-undo-a-mistake.sql`](ch05-delta-lake/5.6-undo-a-mistake.sql) | Listing |
| 5.7 | [`5.7-change-data-feed.sql`](ch05-delta-lake/5.7-change-data-feed.sql) | Listing |
| 5.7 | [`5.7-change-data-feed-2.sql`](ch05-delta-lake/5.7-change-data-feed-2.sql) | Listing |
| 5.9 | [`5.9-uniform-one-delta-table-readable-as-iceberg.sql`](ch05-delta-lake/5.9-uniform-one-delta-table-readable-as-iceberg.sql) | Listing |
| 5.9 | [`5.9-managed-iceberg-tables.sql`](ch05-delta-lake/5.9-managed-iceberg-tables.sql) | Listing |

## Chapter 6: Data Layout and Table Optimization

| Section | File | Type |
| --- | --- | --- |
| 6.2 | [`6.2-partitioning-and-why-to-use-it-rarely.sql`](ch06-data-layout/6.2-partitioning-and-why-to-use-it-rarely.sql) | Fragment |
| 6.2 | [`6.2-partitioning-and-why-to-use-it-rarely-2.sql`](ch06-data-layout/6.2-partitioning-and-why-to-use-it-rarely-2.sql) | Listing |
| 6.3 | [`6.3-choosing-keys-yourself.sql`](ch06-data-layout/6.3-choosing-keys-yourself.sql) | Fragment |
| 6.3 | [`6.3-letting-databricks-choose-cluster-by-auto.sql`](ch06-data-layout/6.3-letting-databricks-choose-cluster-by-auto.sql) | Fragment |
| 6.4 | [`6.4-optimize-compact-and-cluster.sql`](ch06-data-layout/6.4-optimize-compact-and-cluster.sql) | Listing |
| 6.4 | [`6.4-vacuum-delete-files-nobody-needs.sql`](ch06-data-layout/6.4-vacuum-delete-files-nobody-needs.sql) | Listing |
| 6.4 | [`6.4-predictive-optimization-let-the-platform-do-it.sql`](ch06-data-layout/6.4-predictive-optimization-let-the-platform-do-it.sql) | Listing |
| 6.5 | [`6.5-managed-vs-external-tables.sql`](ch06-data-layout/6.5-managed-vs-external-tables.sql) | Fragment |

## Chapter 7: Unity Catalog Fundamentals

| Section | File | Type |
| --- | --- | --- |
| 7.2 | [`7.2-2-external-locations.sql`](ch07-unity-catalog/7.2-2-external-locations.sql) | Listing |
| 7.2 | [`7.2-3-managed-storage-locations.sql`](ch07-unity-catalog/7.2-3-managed-storage-locations.sql) | Listing |
| 7.3 | [`7.3-views-for-safe-exposure.sql`](ch07-unity-catalog/7.3-views-for-safe-exposure.sql) | Listing |
| 7.3 | [`7.3-functions-as-shared-logic.sql`](ch07-unity-catalog/7.3-functions-as-shared-logic.sql) | Listing |
| 7.3 | [`7.3-metric-views-one-definition-of-each-number.sql`](ch07-unity-catalog/7.3-metric-views-one-definition-of-each-number.sql) | Listing |
| 7.4 | [`7.4-comment-everything.sql`](ch07-unity-catalog/7.4-comment-everything.sql) | Listing |
| 7.4 | [`7.4-tag-for-meaning-and-control.sql`](ch07-unity-catalog/7.4-tag-for-meaning-and-control.sql) | Listing |
| 7.5 | [`7.5-migrating-from-the-hive-metastore.sql`](ch07-unity-catalog/7.5-migrating-from-the-hive-metastore.sql) | Listing |

## Chapter 8: Security, Access Control and Lineage

| Section | File | Type |
| --- | --- | --- |
| 8.2 | [`8.2-inheritance-flows-down.sql`](ch08-security-and-lineage/8.2-inheritance-flows-down.sql) | Listing |
| 8.2 | [`8.2-ownership.sql`](ch08-security-and-lineage/8.2-ownership.sql) | Listing |
| 8.2 | [`8.2-checking-access.sql`](ch08-security-and-lineage/8.2-checking-access.sql) | Listing |
| 8.3 | [`8.3-row-filters-who-sees-which-rows.sql`](ch08-security-and-lineage/8.3-row-filters-who-sees-which-rows.sql) | Listing |
| 8.3 | [`8.3-column-masks-what-each-value-shows.sql`](ch08-security-and-lineage/8.3-column-masks-what-each-value-shows.sql) | Listing |
| 8.4 | [`8.4-step-1-tag-the-data.sql`](ch08-security-and-lineage/8.4-step-1-tag-the-data.sql) | Listing |
| 8.4 | [`8.4-step-2-write-one-policy-for-the-whole-catalog.sql`](ch08-security-and-lineage/8.4-step-2-write-one-policy-for-the-whole-catalog.sql) | Listing |
| 8.5 | [`8.5-lineage-automatic-and-down-to-the-column.sql`](ch08-security-and-lineage/8.5-lineage-automatic-and-down-to-the-column.sql) | Listing |
| 8.5 | [`8.5-audit-every-action-recorded.sql`](ch08-security-and-lineage/8.5-audit-every-action-recorded.sql) | Listing |

## Chapter 9: Sharing and Federation

| Section | File | Type |
| --- | --- | --- |
| 9.1 | [`9.1-sharing-shopspheres-sales-data-with-finance.sql`](ch09-sharing-and-federation/9.1-sharing-shopspheres-sales-data-with-finance.sql) | Listing |
| 9.1 | [`9.1-sharing-shopspheres-sales-data-with-finance-2.sql`](ch09-sharing-and-federation/9.1-sharing-shopspheres-sales-data-with-finance-2.sql) | Listing |
| 9.3 | [`9.3-federating-shopspheres-live-order-database.sql`](ch09-sharing-and-federation/9.3-federating-shopspheres-live-order-database.sql) | Listing |

## Chapter 10: Batch Ingestion Patterns

| Section | File | Type |
| --- | --- | --- |
| 10.2 | [`10.2-read-files-for-one-off-and-full-loads.sql`](ch10-batch-ingestion/10.2-read-files-for-one-off-and-full-loads.sql) | Listing |
| 10.2 | [`10.2-full-loads-with-ctas.sql`](ch10-batch-ingestion/10.2-full-loads-with-ctas.sql) | Listing |
| 10.3 | [`10.3-loading-shopspheres-daily-crm-exports.sql`](ch10-batch-ingestion/10.3-loading-shopspheres-daily-crm-exports.sql) | Listing |
| 10.4 | [`10.4-file-formats-and-their-quirks.sql`](ch10-batch-ingestion/10.4-file-formats-and-their-quirks.sql) | Listing |
| 10.5 | [`10.5-the-rescued-data-column.sql`](ch10-batch-ingestion/10.5-the-rescued-data-column.sql) | Listing |

## Chapter 11: Auto Loader and Incremental Ingestion

| Section | File | Type |
| --- | --- | --- |
| 11.2 | [`11.2-your-first-auto-loader-stream.sql`](ch11-auto-loader/11.2-your-first-auto-loader-stream.sql) | Listing |
| 11.2 | [`11.2-your-first-auto-loader-stream.py`](ch11-auto-loader/11.2-your-first-auto-loader-stream.py) | Listing |
| 11.2 | [`11.2-your-first-auto-loader-stream-2.sql`](ch11-auto-loader/11.2-your-first-auto-loader-stream-2.sql) | Listing |
| 11.3 | [`11.3-file-events-recommended-at-scale.py`](ch11-auto-loader/11.3-file-events-recommended-at-scale.py) | Fragment |
| 11.5 | [`11.5-triggers-continuous-or-incremental-batch.py`](ch11-auto-loader/11.5-triggers-continuous-or-incremental-batch.py) | Fragment |
| 11.6 | [`11.6-auto-loader-in-sql-and-declarative-pipelines.sql`](ch11-auto-loader/11.6-auto-loader-in-sql-and-declarative-pipelines.sql) | Listing |
| 11.6 | [`11.6-auto-loader-in-sql-and-declarative-pipelines.py`](ch11-auto-loader/11.6-auto-loader-in-sql-and-declarative-pipelines.py) | Listing |

## Chapter 12: Lakeflow Connect and Change Data Capture

| Section | File | Type |
| --- | --- | --- |
| 12.4 | [`12.4-querying-an-scd-type-2-table.sql`](ch12-lakeflow-connect-and-cdc/12.4-querying-an-scd-type-2-table.sql) | Listing |
| 12.5 | [`12.5-orders-scd-type-1-from-a-change-feed.sql`](ch12-lakeflow-connect-and-cdc/12.5-orders-scd-type-1-from-a-change-feed.sql) | Listing |
| 12.5 | [`12.5-customers-scd-type-2-with-selected-history.sql`](ch12-lakeflow-connect-and-cdc/12.5-customers-scd-type-2-with-selected-history.sql) | Listing |
| 12.6 | [`12.6-push-based-ingestion-with-zerobus-ingest.py`](ch12-lakeflow-connect-and-cdc/12.6-push-based-ingestion-with-zerobus-ingest.py) | Listing |

## Chapter 13: Medallion Architecture in Practice

| Section | File | Type |
| --- | --- | --- |
| 13.2 | [`13.2-shopspheres-silver-tables.sql`](ch13-medallion/13.2-shopspheres-silver-tables.sql) | Listing |
| 13.4 | [`13.4-a-dimension.sql`](ch13-medallion/13.4-a-dimension.sql) | Listing |
| 13.4 | [`13.4-the-fact-table-with-an-as-of-join.sql`](ch13-medallion/13.4-the-fact-table-with-an-as-of-join.sql) | Listing |
| 13.4 | [`13.4-aggregates-for-dashboards.sql`](ch13-medallion/13.4-aggregates-for-dashboards.sql) | Listing |

## Chapter 14: Structured Streaming

| Section | File | Type |
| --- | --- | --- |
| 14.2 | [`14.2-kafka.py`](ch14-structured-streaming/14.2-kafka.py) | Listing |
| 14.2 | [`14.2-delta-tables-as-a-stream.py`](ch14-structured-streaming/14.2-delta-tables-as-a-stream.py) | Listing |
| 14.3 | [`14.3-windows.py`](ch14-structured-streaming/14.3-windows.py) | Listing |
| 14.3 | [`14.3-watermarks-when-to-stop-waiting.py`](ch14-structured-streaming/14.3-watermarks-when-to-stop-waiting.py) | Listing |
| 14.4 | [`14.4-deduplication.py`](ch14-structured-streaming/14.4-deduplication.py) | Listing |
| 14.4 | [`14.4-stream-static-joins.py`](ch14-structured-streaming/14.4-stream-static-joins.py) | Listing |
| 14.4 | [`14.4-stream-stream-joins.py`](ch14-structured-streaming/14.4-stream-stream-joins.py) | Listing |
| 14.5 | [`14.5-foreachbatch-any-logic-per-micro-batch.py`](ch14-structured-streaming/14.5-foreachbatch-any-logic-per-micro-batch.py) | Listing |
| 14.6 | [`14.6-shopspheres-low-stock-alert.py`](ch14-structured-streaming/14.6-shopspheres-low-stock-alert.py) | Listing |

## Chapter 15: Lakeflow Spark Declarative Pipelines

| Section | File | Type |
| --- | --- | --- |
| 15.2 | [`15.2-flows.sql`](ch15-declarative-pipelines/15.2-flows.sql) | Listing |
| 15.3 | [`15.3-expectations-data-quality-rules.sql`](ch15-declarative-pipelines/15.3-expectations-data-quality-rules.sql) | Listing |
| 15.3 | [`15.3-expectations-data-quality-rules.py`](ch15-declarative-pipelines/15.3-expectations-data-quality-rules.py) | Listing |
| 15.3 | [`15.3-quarantine-instead-of-drop.sql`](ch15-declarative-pipelines/15.3-quarantine-instead-of-drop.sql) | Listing |
| 15.4 | [`15.4-shopspheres-full-pipeline.txt`](ch15-declarative-pipelines/15.4-shopspheres-full-pipeline.txt) | Folder layout |
| 15.4 | [`15.4-the-orders-path-end-to-end.sql`](ch15-declarative-pipelines/15.4-the-orders-path-end-to-end.sql) | Listing |
| 15.5 | [`15.5-the-event-log.sql`](ch15-declarative-pipelines/15.5-the-event-log.sql) | Listing |

## Chapter 16: SQL-First Engineering with Databricks SQL

| Section | File | Type |
| --- | --- | --- |
| 16.2 | [`16.2-pipelines-in-pure-sql.sql`](ch16-databricks-sql/16.2-pipelines-in-pure-sql.sql) | Listing |
| 16.3 | [`16.3-sql-scripting.sql`](ch16-databricks-sql/16.3-sql-scripting.sql) | Listing |
| 16.3 | [`16.3-sql-functions.sql`](ch16-databricks-sql/16.3-sql-functions.sql) | Listing |
| 16.3 | [`16.3-stored-procedures.sql`](ch16-databricks-sql/16.3-stored-procedures.sql) | Listing |
| 16.4 | [`16.4-a-dbt-project-for-shopspheres-marketing-team.txt`](ch16-databricks-sql/16.4-a-dbt-project-for-shopspheres-marketing-team.txt) | Folder layout |
| 16.4 | [`16.4-a-dbt-project-for-shopspheres-marketing-team.sql`](ch16-databricks-sql/16.4-a-dbt-project-for-shopspheres-marketing-team.sql) | Listing |

## Chapter 17: Lakeflow Jobs

| Section | File | Type |
| --- | --- | --- |
| 17.2 | [`17.2-shopspheres-daily-job.yml`](ch17-lakeflow-jobs/17.2-shopspheres-daily-job.yml) | Listing |
| 17.3 | [`17.3-task-values-passing-results-downstream.py`](ch17-lakeflow-jobs/17.3-task-values-passing-results-downstream.py) | Listing |
| 17.3 | [`17.3-looping-for-each.yml`](ch17-lakeflow-jobs/17.3-looping-for-each.yml) | Listing |

## Chapter 18: Declarative Automation Bundles and CI/CD

| Section | File | Type |
| --- | --- | --- |
| 18.2 | [`18.2-anatomy-of-databricks-yml.txt`](ch18-bundles-and-ci-cd/18.2-anatomy-of-databricks-yml.txt) | Folder layout |
| 18.2 | [`18.2-anatomy-of-databricks-yml.yml`](ch18-bundles-and-ci-cd/18.2-anatomy-of-databricks-yml.yml) | Listing |
| 18.2 | [`18.2-anatomy-of-databricks-yml-2.yml`](ch18-bundles-and-ci-cd/18.2-anatomy-of-databricks-yml-2.yml) | Listing |
| 18.3 | [`18.3-the-bundle-lifecycle-init-validate-deploy-run.sh`](ch18-bundles-and-ci-cd/18.3-the-bundle-lifecycle-init-validate-deploy-run.sh) | Fragment |
| 18.4 | [`18.4-make-code-testable.py`](ch18-bundles-and-ci-cd/18.4-make-code-testable.py) | Listing |
| 18.4 | [`18.4-unit-tests-with-pytest-and-databricks-connect.py`](ch18-bundles-and-ci-cd/18.4-unit-tests-with-pytest-and-databricks-connect.py) | Listing |
| 18.5 | [`18.5-authentication-without-secrets.yml`](ch18-bundles-and-ci-cd/18.5-authentication-without-secrets.yml) | Listing |

## Chapter 19: Performance Tuning and Cost Optimisation

| Section | File | Type |
| --- | --- | --- |
| 19.4 | [`19.4-cost-per-product-over-the-last-30-days.sql`](ch19-performance-and-cost/19.4-cost-per-product-over-the-last-30-days.sql) | Listing |
| 19.4 | [`19.4-the-20-most-expensive-jobs.sql`](ch19-performance-and-cost/19.4-the-20-most-expensive-jobs.sql) | Listing |
| 19.4 | [`19.4-cost-by-team-using-tags.sql`](ch19-performance-and-cost/19.4-cost-by-team-using-tags.sql) | Listing |

## Chapter 20: Monitoring, Data Quality and Incident Response

| Section | File | Type |
| --- | --- | --- |
| 20.2 | [`20.2-failure-rate-and-duration-per-job-last-7-days.sql`](ch20-monitoring/20.2-failure-rate-and-duration-per-job-last-7-days.sql) | Listing |
| 20.2 | [`20.2-pipeline-health-from-the-event-log.sql`](ch20-monitoring/20.2-pipeline-health-from-the-event-log.sql) | Listing |
| 20.3 | [`20.3-anomaly-detection.sql`](ch20-monitoring/20.3-anomaly-detection.sql) | Listing |
| 20.4 | [`20.4-sql-alerts.sql`](ch20-monitoring/20.4-sql-alerts.sql) | Listing |
| 20.4 | [`20.4-sql-alerts-2.sql`](ch20-monitoring/20.4-sql-alerts-2.sql) | Listing |
| 20.5 | [`20.5-a-runbook.md`](ch20-monitoring/20.5-a-runbook.md) | Listing |

## Chapter 21: Serving Data: BI, Genie, Apps and Lakebase

| Section | File | Type |
| --- | --- | --- |
| 21.4 | [`21.4-shopspheres-store-assistant-app.py`](ch21-serving/21.4-shopspheres-store-assistant-app.py) | Listing |
| 21.4 | [`21.4-shopspheres-store-assistant-app.yml`](ch21-serving/21.4-shopspheres-store-assistant-app.yml) | Listing |
| 21.5 | [`21.5-using-lakebase-from-the-app.py`](ch21-serving/21.5-using-lakebase-from-the-app.py) | Listing |
| 21.6 | [`21.6-delta-sharing.sql`](ch21-serving/21.6-delta-sharing.sql) | Listing |

## Chapter 22: AI-Assisted Data Engineering

| Section | File | Type |
| --- | --- | --- |
| 22.4 | [`22.4-shopsphere-making-sense-of-product-reviews.sql`](ch22-ai-assisted-engineering/22.4-shopsphere-making-sense-of-product-reviews.sql) | Listing |

## Appendix B: PySpark and SQL Cheat Sheet

| Section | File | Type |
| --- | --- | --- |
| B | [`declarative-pipelines-python.py`](appendix-b-pyspark-and-sql-cheat-sheet/declarative-pipelines-python.py) | Listing |

## Appendix C: Delta Lake and Table Commands

| Section | File | Type |
| --- | --- | --- |
| C | [`time-travel-and-recovery.sql`](appendix-c-delta-lake-and-table-commands/time-travel-and-recovery.sql) | Listing |
| C | [`changing-data.sql`](appendix-c-delta-lake-and-table-commands/changing-data.sql) | Listing |
| C | [`schema.sql`](appendix-c-delta-lake-and-table-commands/schema.sql) | Fragment |
| C | [`change-data-feed-and-cloning.sql`](appendix-c-delta-lake-and-table-commands/change-data-feed-and-cloning.sql) | Listing |
| C | [`governance-on-tables.sql`](appendix-c-delta-lake-and-table-commands/governance-on-tables.sql) | Listing |
