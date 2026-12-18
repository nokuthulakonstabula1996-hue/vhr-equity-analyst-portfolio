# 4 Python: Press Releases, Ratios and Total Return

The data used here was made up for the course, and that includes the press releases.

Everything is in one notebook, VHRPythonAnalysis.ipynb. You can read it on GitHub without running anything. It does four things:

1. Reads the VHR press releases from a web page using BeautifulSoup, and adds the ones from the database.
2. Tags each press release by topic (customer value, store operations, growth, digital and ESG) by looking for keywords.
3. Works out ratios for VHR and the other four, like growth, margins, return on equity, cash flow and debt.
4. Works out total return over five years, which is the share price change plus dividends.

At the end there is a small function that does the summary for any company, so you don't have to repeat the steps by hand.

## How to run it

```bash
pip install -r requirements.txt
cd "4 Python"
jupyter notebook VHRPythonAnalysis.ipynb
```

The results are saved as CSV files and charts in the Outputs folder.

![Ratios against peers](Outputs/PeerRatios2025.png)
![Share price against peers](Outputs/PriceGrowthVsPeers.png)

## What I found

- Most of VHR's press releases talk about store operations and giving customers value, which fits a low price retailer.
- VHR has a low margin (10%) but a high return on equity (18%), the second best of the five.
- Over five years VHR made about 27% from the share price and about 17% from dividends, so about 44% in total. That puts it fourth out of five. All five shares moved up and down by about the same amount.
