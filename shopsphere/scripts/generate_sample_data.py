# Databricks notebook source
# ShopSphere sample-data generator (Section 3.6 of "Databricks for Data Engineers").
# Same seed and rows as the printed listing. Order events also carry order_ts,
# the time the order was placed (see ERRATA.md).
import csv, json, os, random
from datetime import datetime, timedelta

# Runs as a Databricks notebook or job task (widgets), or locally:
#   python generate_sample_data.py --days 3 --base ./landing
try:
    dbutils.widgets.text("catalog", "dev")                  # noqa: F821
    dbutils.widgets.text("days", "3")                       # noqa: F821
    catalog = dbutils.widgets.get("catalog")                # noqa: F821
    days = int(dbutils.widgets.get("days"))                 # noqa: F821
    BASE = f"/Volumes/{catalog}/raw/landing"
except NameError:                                           # not on Databricks
    import argparse
    ap = argparse.ArgumentParser(description="Generate ShopSphere sample data")
    ap.add_argument("--days", type=int, default=3)
    ap.add_argument("--base", default="./landing", help="output folder")
    a = ap.parse_args()
    days, BASE = a.days, a.base
    catalog = None

if catalog and catalog.endswith("prod"):
    raise ValueError("Refusing to write sample data into a production catalog")

random.seed(42)                      # same data on every run
START = datetime(2026, 11, 1)
N_CUSTOMERS = 1000

FIRST = ["Aarav", "Diya", "Kabir", "Meera", "Liam", "Emma", "Noah", "Sofia", "Arjun", "Zara"]
LAST = ["Sharma", "Patel", "Iyer", "Khan", "Smith", "Garcia", "Mueller", "Rossi", "Das", "Lee"]
CITIES = [("Mumbai", "West"), ("Delhi", "North"), ("Bengaluru", "South"),
          ("Kolkata", "East"), ("Pune", "West")]
TIERS = ["bronze", "silver", "gold"]

STORES = [{"store_id": f"S{i:03d}", "city": c, "region": r}
          for i, (c, r) in enumerate(CITIES, 1)]
PRODUCTS = [{"product_id": f"P{i:04d}", "name": f"Product {i}",
             "category": random.choice(["grocery", "electronics", "apparel", "home"]),
             "price": round(random.uniform(50, 5000), 2)} for i in range(1, 201)]


def write_json_lines(path, rows):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w") as f:
        for r in rows:
            f.write(json.dumps(r) + "\n")


def write_csv(path, rows):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)


def rand_ts(start, seconds=86400):
    return start + timedelta(seconds=random.randint(0, seconds - 1))


# Reference data: stores and products
write_csv(f"{BASE}/reference/stores.csv", STORES)
write_csv(f"{BASE}/reference/products.csv", PRODUCTS)

order_id = 0
for d in range(days):
    day = START + timedelta(days=d)
    folder = day.strftime("%Y-%m-%d")

    # 1. CRM: a full daily export; about 5% of customers change tier or city
    customers = []
    for c in range(1, N_CUSTOMERS + 1):
        changed = random.random() < 0.05
        city, region = random.choice(CITIES) if changed else CITIES[c % len(CITIES)]
        customers.append({
            "customer_id": f"C{c:05d}", "first_name": FIRST[c % 10],
            "last_name": LAST[(c // 10) % 10], "email": f"user{c}@example.com",
            "city": city, "region": region,
            "loyalty_tier": TIERS[(c + (1 if changed else 0)) % 3],
            "export_date": folder})
    write_csv(f"{BASE}/crm/{folder}/customers.csv", customers)

    # 2. Orders: change events (inserts, then status updates), ~1% bad records
    events, placed = [], []
    for _ in range(500):
        order_id += 1
        p = random.choice(PRODUCTS)
        ts = rand_ts(day)
        o = {"op": "INSERT", "order_id": order_id,
             "customer_id": f"C{random.randint(1, N_CUSTOMERS):05d}",
             "store_id": random.choice(STORES)["store_id"],
             "product_id": p["product_id"], "quantity": random.randint(1, 5),
             "unit_price": p["price"], "status": "PLACED",
             "order_ts": ts.isoformat(), "event_ts": ts.isoformat()}
        if random.random() < 0.01:
            o["quantity"] = -1             # a bad record for the data-quality chapters
        events.append(o)
        placed.append((o, ts))
    for o, ts in random.sample(placed, 150):
        later = ts + timedelta(minutes=random.randint(5, 600))
        events.append({**o, "op": "UPDATE",
                       "status": random.choice(["SHIPPED", "CANCELLED"]),
                       "event_ts": later.isoformat()})
    events.sort(key=lambda e: e["event_ts"])
    write_json_lines(f"{BASE}/orders/{folder}/orders_cdc.json", events)

    # 3. Clickstream: one file per hour
    for hour in range(24):
        clicks = []
        for i in range(200):
            clicks.append({
                "event_id": f"evt-{folder}-{hour:02d}-{i:04d}",
                "session_id": f"sess-{random.randint(1, 5000)}",
                "customer_id": f"C{random.randint(1, N_CUSTOMERS):05d}" if random.random() < 0.6 else None,
                "event_type": random.choices(["page_view", "add_to_cart", "purchase"], weights=[85, 12, 3])[0],
                "product_id": random.choice(PRODUCTS)["product_id"],
                "device": random.choice(["web", "ios", "android"]),
                "event_ts": rand_ts(day + timedelta(hours=hour), 3600).isoformat()})
        write_json_lines(f"{BASE}/clickstream/{folder}/clicks_{hour:02d}.json", clicks)

    # 4. Shelf sensors: 20 shelves per store, a reading every 15 minutes
    readings = []
    for s in STORES:
        for shelf in range(1, 21):
            product = PRODUCTS[(shelf * 7) % len(PRODUCTS)]
            stock = random.randint(20, 60)
            for q in range(96):
                stock = max(0, stock - random.randint(0, 2))
                if stock < 5 and random.random() < 0.3:
                    stock = random.randint(40, 60)     # restocked
                readings.append({
                    "shelf_id": f"{s['store_id']}-SH{shelf:02d}", "store_id": s["store_id"],
                    "product_id": product["product_id"], "stock_level": stock,
                    "temperature_c": round(random.gauss(21, 1.5), 1),
                    "reading_ts": (day + timedelta(minutes=15 * q)).isoformat()})
    write_json_lines(f"{BASE}/sensors/{folder}/readings.json", readings)

    print(f"{folder}: {len(customers)} customers, {len(events)} order events, "
          f"{24 * 200} clicks, {len(readings)} sensor readings")
