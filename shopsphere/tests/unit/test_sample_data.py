# Checks the generator writes the volumes stated in Section 3.6:
# with days = 3, about 3,000 customer rows, 1,950 order events,
# 14,400 clicks and 28,800 sensor readings.
import json, os, subprocess, sys, csv

HERE = os.path.dirname(__file__)
SCRIPT = os.path.join(HERE, "..", "..", "scripts", "generate_sample_data.py")

def count_json(folder):
    n = 0
    for root, _, files in os.walk(folder):
        for f in files:
            with open(os.path.join(root, f)) as fh:
                n += sum(1 for _ in fh)
    return n

def test_generator_counts(tmp_path):
    base = tmp_path / "landing"
    subprocess.run([sys.executable, SCRIPT, "--days", "3", "--base", str(base)], check=True)
    customers = 0
    for root, _, files in os.walk(base / "crm"):
        for f in files:
            with open(os.path.join(root, f)) as fh:
                customers += sum(1 for _ in csv.DictReader(fh))
    assert customers == 3000
    assert count_json(base / "orders") == 1950
    assert count_json(base / "clickstream") == 14400
    assert count_json(base / "sensors") == 28800

def test_generator_is_repeatable(tmp_path):
    a, b = tmp_path / "a", tmp_path / "b"
    for p in (a, b):
        subprocess.run([sys.executable, SCRIPT, "--days", "1", "--base", str(p)], check=True)
    f = "orders/2026-11-01/orders_cdc.json"
    assert (a / f).read_text() == (b / f).read_text()

def test_bad_records_exist(tmp_path):
    base = tmp_path / "landing"
    subprocess.run([sys.executable, SCRIPT, "--days", "3", "--base", str(base)], check=True)
    bad = 0
    for root, _, files in os.walk(base / "orders"):
        for f in files:
            with open(os.path.join(root, f)) as fh:
                rows = [json.loads(line) for line in fh]
                bad += sum(1 for r in rows if r["quantity"] <= 0)
                # every event carries the time its order was placed (ERRATA.md)
                assert all(r["order_ts"] <= r["event_ts"] for r in rows)
    assert bad == 32      # quarantined by silver.orders_quarantine
