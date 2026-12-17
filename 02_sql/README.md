# 02 · SQL: Querying the VHR peer database

> **Data note:** All data is fictional classroom content from *The Expanded Equity Analyst Skillset* course. It does not describe any real company.

## What this section does

I used SQL to answer analyst questions about **ValueHub Retail (VHR)** and compare it with four peers (MRG, PLC, SMT, USL).

| File | What it is |
|---|---|
| [`vhr_analysis.sql`](vhr_analysis.sql) | 15 commented queries, each answering one business question |
| [`run_queries.py`](run_queries.py) | Small helper that runs every query and saves the results |
| [`outputs/`](outputs/) | One CSV per query |

## How to run it

**Option A: DB Browser for SQLite.** Open `data/vhr_peers.db`, go to *Execute SQL*, and paste any query.

**Option B: Python.** From the repo root:

```bash
pip install -r requirements.txt
python 02_sql/run_queries.py
```

## SQL skills shown

| Skill | Queries |
|---|---|
| `SELECT`, `WHERE`, `ORDER BY`, `CAST`, `ROUND` | 01, 02 |
| Window functions (`LAG`, `RANK`) | 03, 04 |
| Calculated ratios | 05 |
| `GROUP BY` and `HAVING` | 06, 11 |
| Data quality checks (`COALESCE`, `NULLIF`) | 07 |
| `JOIN` across tables | 08, 09, 10, 12 |
| Date dimension (`Calendar` table) | 10 |
| `CASE` business logic | 12 |
| `UNION ALL` | 14, 15 |
| CTEs (`WITH`) | 10, 15 |

## What I found

- **Steady growth.** VHR revenue grew about 8% every year, from R30.2bn (2021) to R41.1bn (2025). EPS rose from 2.68 to 3.98.
- **Thin margins, strong returns.** VHR's EBITDA margin is about 10%, below the peer average of 15%. Its ROE of 18% is above the peer average of 14.4% because it turns over a lot of stock and uses more debt.
- **More debt than peers.** Debt/Equity is 0.93 against a peer average of 0.60. Net debt is about 1.6x EBITDA, which is manageable.
- **Good cash conversion.** Operating cash flow is about 1.4 to 1.8 times net income every year, and free cash flow is positive.
- **Gauteng-heavy footprint.** 36 of 140 stores are in Gauteng, and most revenue comes from standalone stores.
- **Clean lease data.** No missing lease types (109 leased, 31 owned).
- **Q4 seasonality.** December 2025 was the biggest month (about R4.1bn).
- **Valuation gap.** Consensus says **Hold**, but the scenario valuation model says **BUY**, with a 2025 target of R50.21 against a share price of R44.43 (about 13% upside).
