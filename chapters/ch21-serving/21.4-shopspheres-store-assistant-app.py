# Databricks for Data Engineers | Section 21.4 Databricks Apps | ShopSphere's store assistant app

# app.py
import os
import streamlit as st
from databricks import sql
from databricks.sdk.core import Config

cfg = Config()   # picks up the app's credentials automatically

def query(q: str):
    with sql.connect(
        server_hostname=cfg.host,
        http_path=f"/sql/1.0/warehouses/{os.environ['DATABRICKS_WAREHOUSE_ID']}",
        credentials_provider=lambda: cfg.authenticate,
    ) as conn, conn.cursor() as cur:
        cur.execute(q)
        return cur.fetchall_arrow().to_pandas()

st.title("ShopSphere store assistant")
sales = query("SELECT store_name, revenue, orders FROM prod.gold.store_performance")
st.dataframe(sales)
