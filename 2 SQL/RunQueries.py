"""Run every query in VHRAnalysis.sql and save each result as a CSV.

Usage (from the repo root):
    python "2 SQL/RunQueries.py"

You can also open Data/VHRPeers.db in DB Browser for SQLite and paste the
queries in one at a time.
"""
from pathlib import Path
import sqlite3

import pandas as pd

HERE = Path(__file__).resolve().parent
DB_PATH = HERE.parent / "Data" / "VHRPeers.db"
SQL_PATH = HERE / "VHRAnalysis.sql"
OUT_DIR = HERE / "Outputs"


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
