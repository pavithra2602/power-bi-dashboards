"""Builds a SQLite database from the CSVs, creates the reporting views and exports each view to CSV (exports/).
Author: Pavithra Menon
Run from repo root:  python sql-powerbi-report/create_views_and_export.py"""
import sqlite3
from pathlib import Path
import pandas as pd

here = Path(__file__).parent
ROOT = here.parent
con = sqlite3.connect(":memory:")
con.executescript((here / "schema.sql").read_text())
for table, src in [("customers", "customers.csv"), ("orders", "retail_sales.csv")]:
    df = pd.read_csv(ROOT / "data" / src)
    cols = [r[1] for r in con.execute(f"PRAGMA table_info({table})")]
    df[cols].to_sql(table, con, if_exists="append", index=False)
con.executescript((here / "views.sql").read_text())
out = here / "exports"; out.mkdir(exist_ok=True)
for v in ["vw_sales_detail", "vw_monthly_kpis", "vw_customer_rfm"]:
    df = pd.read_sql(f"SELECT * FROM {v}", con)
    df.to_csv(out / f"{v}.csv", index=False)
    print(f"{v}: {len(df):,} rows")
