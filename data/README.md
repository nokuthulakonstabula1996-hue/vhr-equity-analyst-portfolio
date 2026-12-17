# Data

> **All data in this folder is fictional classroom content** from *The Expanded Equity Analyst Skillset* course (July 2026). The companies, prices, financials, stores and press releases are simulated for teaching. They do not describe any real business and are not investment information.

| File | What it is |
|---|---|
| `vhr_peers.db` | SQLite database: 5 simulated South African retailers (MRG, VHR, USL, PLC, SMT), 2021 to 2025 |
| `VHR_press_releases.html` | Three fictional VHR press releases, used for the Python parsing exercise |

## Main tables in `vhr_peers.db`

| Table | Rows | Grain |
|---|---|---|
| `Companies` | 5 | One row per company |
| `Financial_Statements` | 25 | Company × year (values in R'000) |
| `Valuations`, `Scenario_Valuation_Matrix` | 25 | Company × year |
| `Valuation_Assumptions` | 5 | Company (risk-free rate, ERP, beta, WACC) |
| `Share_Prices` | 6,240 | Company × trading day |
| `Stores` | 500 | Store |
| `Store_Performance` | 30,000 | Store × month |
| `Inventory` | 20,000 | Store × category × year |
| `ESG_Metrics` | 25 | Company × year |
| `Corporate_Events`, `Press_Releases` | 15 each | Event |
| `Macroeconomic_Data` | 60 | Month |
| `Calendar` | 1,826 | Day |
| `Data_Dictionary` | 237 | Field definitions for every table |

Every column is stored as **TEXT**, so the code converts values to numbers (`CAST` in SQL, `pd.to_numeric` in Python, `as.numeric` in R).
