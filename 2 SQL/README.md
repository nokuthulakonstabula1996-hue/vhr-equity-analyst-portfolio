# 2 SQL: Asking Questions of the Database

The data used here was made up for the course.

In this part I used SQL to find out more about VHR and how it compares with the other four retailers. There are three things in this folder:

- **VHRAnalysis.sql** has 15 queries. Each one starts with a comment saying what question it answers.
- **RunQueries.py** is a small Python script that runs all the queries and saves the results.
- **Outputs** has the result of each query saved as a CSV file.

## How to run it

The easiest way is DB Browser for SQLite. Open Data/VHRPeers.db, go to the Execute SQL tab, and paste in any query.

You can also run them all at once with Python from the main folder:

```bash
pip install -r requirements.txt
python "2 SQL/RunQueries.py"
```

## What the queries cover

I started simple with SELECT, WHERE and ORDER BY, and then moved on to:

- GROUP BY and HAVING to count stores by province
- JOINs to link stores to their monthly sales
- LAG and RANK to work out growth and rank the companies
- CASE to label VHR as cheap or expensive against its target price
- UNION ALL to put company events and press releases in one list
- WITH (a CTE) to build a small VHR vs peers scorecard
- A check to see if any lease types were missing

## What I found

- VHR's sales grew by about 8% every year, from R30.2bn in 2021 to R41.1bn in 2025.
- Its EBITDA margin is around 10%, which is lower than the 15% average of the others. But its return on equity is 18%, which is higher than their 14.4%. It sells a lot of stock at low prices and uses more debt.
- It has more debt than the others (debt to equity of 0.93 vs 0.60), but net debt is only about 1.6 times EBITDA, so it looks manageable.
- Cash flow is good. Operating cash flow is higher than profit every year.
- Gauteng has the most stores (36 out of 140), and most sales come from standalone stores.
- No lease types were missing. 109 stores are leased and 31 are owned.
- December is the biggest month for sales.
- The market says Hold, but the valuation model says Buy, with a target of R50.21 against a share price of R44.43.
