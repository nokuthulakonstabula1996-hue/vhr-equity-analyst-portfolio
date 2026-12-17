# VHR equity analyst portfolio

**An equity analysis of ValueHub Retail (VHR) using Excel, SQL, R, Python and machine learning.**

Built during *The Expanded Equity Analyst Skillset* course (2026). Each folder uses a different tool on the same dataset, and the capstone brings the results together into one investment view.

> ⚠️ **Data disclaimer:** All data in this repository is **fictional classroom content**. ValueHub Retail and its peers (MRG, USL, PLC, SMT) are simulated South African retailers created for teaching. Nothing here describes a real company or is investment advice.

---

## The question

The market consensus on VHR is **Hold**. The scenario valuation model says **BUY**. **Which does the evidence support?**

**Answer (capstone): lean BUY, moderate conviction.** The share trades about 13% below its blended target. Its historical beta (0.54) is far below the 0.98 used in the valuation, which suggests the cost of equity is overstated. Thin margins and above-peer debt keep conviction moderate. [Read the full case →](06_capstone/README.md)

![Valuation football field](06_capstone/outputs/valuation_football_field.png)

## What's inside

| Folder | Tool | What I did |
|---|---|---|
| [`01_excel`](01_excel) | Excel | Cleaned the peer financials and built a VHR pivot dashboard |
| [`02_sql`](02_sql) | SQL (SQLite) | 15 queries: trends, peer ranking, stores, inventory, valuation, ESG (joins, CTEs, window functions) |
| [`03_r`](03_r) | R / RStudio | Returns, volatility, drawdown, beta (formula and regression), CAPM cost of equity, rolling beta, ggplot2 charts |
| [`04_python`](04_python) | Python | Parsed the press releases from HTML, tagged themes, calculated ratios and total shareholder return |
| [`05_machine_learning`](05_machine_learning) | scikit-learn | Store revenue regression (R² 0.84) and a next-day price direction classifier |
| [`06_capstone`](06_capstone) | Python | Valuation football field, WACC with historical beta, DCF sensitivity, investment memo |
| [`data`](data) | | SQLite database and press release HTML |

## Key findings at a glance

| | |
|---|---|
| Revenue | R41.1bn in FY2025, growing 8% a year |
| EBITDA margin | 10.0%, against a peer average of 15.0% |
| ROE | 18.0%, 2nd of 5 |
| 5-year total return | about 44% (price plus dividends), 4th of 5 |
| Historical beta | 0.54, against 0.98 assumed |
| Share price vs target | R44.43 vs R50.21 (+13%) |

## How to run it

```bash
# Python (SQL runner, notebooks, capstone)
pip install -r requirements.txt
python 02_sql/run_queries.py
python 06_capstone/capstone_analysis.py
jupyter notebook            # then open 04_python/ and 05_machine_learning/

# R: open 03_r/vhr_returns_analysis.R in RStudio, set the working directory
# to that folder, and click Source
```

## Skills shown

**Data:** SQL joins, CTEs, window functions, data quality checks · **Statistics:** returns, volatility, beta, regression, hypothesis testing · **Finance:** ratio analysis, TSR, CAPM, WACC, DCF, relative valuation · **Programming:** Python (pandas, BeautifulSoup, matplotlib), R (dplyr, ggplot2) · **ML:** train/test split, linear regression, random forest, logistic regression, baselines

## About me

Thuli, an aspiring equity analyst building data skills for investment research.
