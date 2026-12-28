# VHR Equity Analyst Portfolio

This is my portfolio from The Expanded Equity Analyst Skillset course (2026). I looked at one company, ValueHub Retail (VHR), using Excel, SQL and R, and compared it with four other retailers.

**Please note:** all the data here is made up for the course. VHR and the other four retailers (MRG, USL, PLC and SMT) are not real companies, and nothing here is investment advice.

## What is in each folder

| Folder | What I did |
|---|---|
| [1 Excel](1%20Excel) | Built a VHR dashboard with pivot tables and charts |
| [2 SQL](2%20SQL) | Wrote 15 queries to look at growth, stores, stock, valuation and ESG |
| [3 R](3%20R) | Worked out returns, risk and beta from daily share prices, with charts |
| [Data](Data) | The database used in all three sections |

## Main numbers for VHR

| | |
|---|---|
| Sales in 2025 | R41.1bn, growing about 8% a year |
| EBITDA margin | 10%, while the others average 15% |
| Return on equity | 18%, second best of the five |
| Debt to equity | 0.93, while the others average 0.60 |
| Share price return over 5 years | 27% |
| Beta | 0.54 from the share price history, but the valuation uses 0.98 |
| Share price vs target | R44.43 vs R50.21 |

## What I found

VHR sells a lot of everyday goods at low prices. Its sales grow steadily and it earns a good return on equity, but its margins are thin and it has more debt than the others. The market says Hold and the course valuation model says Buy. The target price is about 13% above the share price, and the share moves less with the market than the valuation assumes, so I lean towards Buy. The thin margins and the debt are why I'm not more confident.

![Beta chart](3%20R/Outputs/VHRBetaScatter.png)

## How to run it

For SQL, open Data/VHRPeers.db in DB Browser for SQLite and paste in any query from "2 SQL/VHRAnalysis.sql". Or run them all with Python:

```bash
pip install -r requirements.txt
python "2 SQL/RunQueries.py"
```

For R, open "3 R/VHRReturnsAnalysis.R" in RStudio, set the working directory to that folder and click Source.

## What I learned

- Excel: pivot tables, charts and a dashboard with a year filter
- SQL: joining tables, grouping, ranking and checking data for gaps
- R: returns, volatility, beta, regression and simple hypothesis tests

## About me

Nokuthula Konstabula, Trainee Equity Analyst and Master of Finance student at the University of Johannesburg. I am building my data skills for investment research.
