# VHR Equity Analyst Portfolio

This is my portfolio from The Expanded Equity Analyst Skillset course (2026). I looked at one company, ValueHub Retail (VHR), using Excel, SQL, R, Python and some basic machine learning. At the end I put it all together in a short investment case.

**Please note:** all the data here is made up for the course. VHR and the other four retailers (MRG, USL, PLC and SMT) are not real companies, and nothing here is investment advice.

## The question I tried to answer

The market says VHR is a Hold. The course valuation model says it is a Buy. I wanted to see which one the numbers back up.

My answer is that I lean towards Buy, but I'm not very confident about it. The share price is about 13% below the target price. VHR also moves less with the market than the valuation assumes, so I think the valuation is being too careful. On the other side, VHR makes thin margins and carries more debt than the others. You can read the full write up in the [Capstone folder](6%20Capstone/README.md).

![Valuation chart](6%20Capstone/Outputs/ValuationFootballField.png)

## What is in each folder

| Folder | What I did |
|---|---|
| [1 Excel](1%20Excel) | Cleaned the financial data and built a VHR dashboard with pivot tables |
| [2 SQL](2%20SQL) | Wrote 15 queries to look at growth, stores, stock, valuation and ESG |
| [3 R](3%20R) | Worked out returns, risk and beta from daily share prices, with charts |
| [4 Python](4%20Python) | Read the press releases from a web page, worked out ratios and total return |
| [5 Machine Learning](5%20Machine%20Learning) | Predicted store sales, and tried (and failed) to predict the share price |
| [6 Capstone](6%20Capstone) | Brought it all together into one investment view |
| [Data](Data) | The database and the press releases page |

## Main numbers for VHR

| | |
|---|---|
| Sales in 2025 | R41.1bn, growing about 8% a year |
| EBITDA margin | 10%, while the others average 15% |
| Return on equity | 18%, second best of the five |
| Return over 5 years | About 44% including dividends, fourth of five |
| Beta | 0.54 from the share price history, but the valuation uses 0.98 |
| Share price vs target | R44.43 vs R50.21 |

## How to run it

For the Python parts, install the packages first and then run the scripts:

```bash
pip install -r requirements.txt
python "2 SQL/RunQueries.py"
python "6 Capstone/CapstoneAnalysis.py"
jupyter notebook
```

Jupyter will open in your browser, and from there you can open the notebooks in the "4 Python" and "5 Machine Learning" folders.

For R, open "3 R/VHRReturnsAnalysis.R" in RStudio, set the working directory to that folder and click Source.

## What I learned

- SQL: joining tables, grouping, ranking and checking data for gaps
- R: returns, volatility, beta, regression and simple hypothesis tests
- Python: pandas, reading HTML, and making charts
- Finance: ratios, total shareholder return, cost of equity, WACC and a simple DCF
- Machine learning: splitting data into training and testing sets, and checking a model against a simple guess before trusting it

## About me

Thuli, an aspiring equity analyst building data skills for investment research.
