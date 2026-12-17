"""Run every query in vhr_analysis.sql and save each result as a CSV.

Usage (from the repo root):
    python 02_sql/run_queries.py

You can also open data/vhr_peers.db in DB Browser for SQLite and paste the
queries in one at a time.
"""
from pathlib import Path
import sqlite3

import pandas as pd

HERE = Path(__file__).resolve().parent
DB_PATH = HERE.parent / "data" / "vhr_peers.db"
SQL_PATH = HERE / "vhr_analysis.sql"
OUT_DIR = HERE / "outputs"


def split_queries(sql_text):
    """Split the .sql file into (name, query) pairs using the '-- name:' lines."""
    queries = []
    for block in sql_text.split("-- name:")[1:]:
        name, _, body = block.partition("\n")
        queries.append((name.strip(), body.strip()))
    return queries


def main():
    OUT_DIR.mkdir(exist_ok=True)
    con = sqlite3.connect(DB_PATH)
    for name, query in split_queries(SQL_PATH.read_text(encoding="utf-8")):
        df = pd.read_sql_query(query, con)
        df.to_csv(OUT_DIR / f"{name}.csv", index=False)
        print(f"\n=== {name} ({len(df)} rows) ===")
        print(df.to_string(index=False))
    con.close()


if __name__ == "__main__":
    main()
