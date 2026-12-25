# app.py (Section 21.4)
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
CATALOG = os.environ.get("SHOPSPHERE_CATALOG", "prod")
sales = query(f"SELECT store_name, revenue, orders FROM {CATALOG}.gold.store_performance")
st.dataframe(sales)
