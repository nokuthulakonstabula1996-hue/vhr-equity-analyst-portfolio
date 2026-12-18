# Data

All the data in this folder was made up for The Expanded Equity Analyst Skillset course. The companies, share prices, financials, stores and press releases are not real.

There are two files:

- **VHRPeers.db** is a SQLite database with five South African retailers (MRG, VHR, USL, PLC and SMT) from 2021 to 2025.
- **VHRPressReleases.html** is a small web page with three VHR press releases. I used it in the Python section.

## What is in the database

- Company details for the five retailers
- Yearly financial statements (amounts are in thousands of rand)
- Valuations, target prices and the assumptions behind them
- Daily share prices, about 1,250 trading days for each company
- 500 stores, with monthly sales for each one
- Stock levels by product category
- ESG scores
- Company events and press releases
- Monthly economic numbers like inflation and interest rates
- A calendar table and a data dictionary that explains every column

One thing to know: every column is saved as text, even the numbers. So the code always turns values into numbers before doing any maths.
