# VHR equity analyst portfolio

**An equity analysis of ValueHub Retail (VHR) using Excel, SQL, R, Python and machine learning.**

Built during *The Expanded Equity Analyst Skillset* course (2026). Each folder uses a different tool on the same dataset, and the capstone brings the results together into one investment view.

> ⚠️ **Data disclaimer:** All data in this repository is **fictional classroom content**. ValueHub Retail and its peers (MRG, USL, PLC, SMT) are simulated South African retailers created for teaching. Nothing here describes a real company or is investment advice.

---

## The question

The market consensus on VHR is **Hold**. The scenario valuation model says **BUY**. **Which does the evidence support?**

**Answer (capstone): lean BUY, moderate conviction.** The share trades about 13% below its blended target. Its historical beta (0.54) is far below the 0.98 used in the valuation, which suggests the cost of equity is overstated. Thin margins and above-peer debt keep conviction moderate. [Read the full case →](6%20Capstone/README.md)

![Valuation football field](6%20Capstone/Outputs/ValuationFootballField.png)

## What's inside

| Folder | Tool | What I did |
|---|---|---|
| [`1 Excel`](1%20Excel) | Excel | Cleaned the peer financials and built a VHR pivot dashboard |
| [`2 SQL`](2%20SQL) | SQL (SQLite) | 15 queries: trends, peer ranking, stores, inventory, valuation, ESG (joins, CTEs, window functions) |
| [`3 R`](3%20R) | R / RStudio | Returns, volatility, drawdown, beta (formula and regression), CAPM cost of equity, rolling beta, ggplot2 charts |
| [`4 Python`](4%20Python) | Python | Parsed the press releases from HTML, tagged themes, calculated ratios and total shareholder return |
| [`5 Machine Learning`](5%20Machine%20Learning) | scikit-learn | Store revenue regression (R² 0.84) and a next-day price direction classifier |
| [`6 Capstone`](6%20Capstone) | Python | Valuation football field, WACC with historical beta, DCF sensitivity, investment memo |
| [`Data`](Data) | | SQLite database and press release HTML |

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
python "2 SQL/RunQueries.py"
python "6 Capstone/CapstoneAnalysis.py"
jupyter notebook            # then open the "4 Python" and "5 Machine Learning" folders

# R: open "3 R/VHRReturnsAnalysis.R" in RStudio, set the working directory
# to that folder, and click Source
```

## Skills shown

**Data:** SQL joins, CTEs, window functions, data quality checks · **Statistics:** returns, volatility, beta, regression, hypothesis testing · **Finance:** ratio analysis, TSR, CAPM, WACC, DCF, relative valuation · **Programming:** Python (pandas, BeautifulSoup, matplotlib), R (dplyr, ggplot2) · **ML:** train/test split, linear regression, random forest, logistic regression, baselines

## About me

Thuli, an aspiring equity analyst building data skills for investment research.
