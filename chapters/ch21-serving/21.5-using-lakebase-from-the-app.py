# Databricks for Data Engineers | Section 21.5 Lakebase: Postgres for the Lakehouse | Using Lakebase from the app

import os, psycopg
from databricks.sdk import WorkspaceClient

w = WorkspaceClient()
token = w.config.oauth_token().access_token   # short-lived; refresh it before expiry

with psycopg.connect(
    host=os.environ["PGHOST"], dbname=os.environ["PGDATABASE"],
    user=os.environ["PGUSER"], password=token, sslmode="require",
) as conn:
    conn.execute(
        "INSERT INTO app.transfer_requests (store_id, product_id, qty) VALUES (%s, %s, %s)",
        ("S003", "P1042", 24),
    )
