# Databricks for Data Engineers | Section 18.3 The Bundle Lifecycle: init, validate, deploy, run | Fragment: part of a larger file, not runnable on its own

databricks auth login --host https://shopsphere-dev.cloud.databricks.com
git switch -c feature/store-exports
# ...edit src/jobs/export_store.py and resources/daily.job.yml...
databricks bundle validate
databricks bundle deploy            # 'dev' is the default target
databricks bundle run shopsphere_daily
git commit -am "Add per-store exports" && git push
