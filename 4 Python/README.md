# 04 · Python: Press releases, ratios and total return

> **Data note:** All data is fictional classroom content from *The Expanded Equity Analyst Skillset* course. The press releases are invented teaching material and are not real company announcements.

## What this section does

The notebook [`VHRPythonAnalysis.ipynb`](VHRPythonAnalysis.ipynb) runs top to bottom and covers four steps:

1. **Web scraping practice.** It parses `VHRPressReleases.html` with BeautifulSoup and combines it with press releases from the database.
2. **Text tagging.** It uses simple keyword rules to tag each release by theme (value, operations, growth, digital, ESG).
3. **Financial ratios.** It calculates growth, margins, ROE, cash conversion, leverage and payout for VHR and its peers.
4. **Total shareholder return.** It works out price return plus dividends over 5 years, with a "growth of R100" chart.

Finally, a reusable `company_snapshot(ticker)` function repeats the analysis for any company.

## How to run it

```bash
pip install -r requirements.txt
cd "4 Python"
jupyter notebook VHRPythonAnalysis.ipynb
```

## Outputs

| File | Description |
|---|---|
| `Outputs/VHRNewsTagged.csv` | All VHR releases with themes and word counts |
| `Outputs/VHRRatios.csv` | VHR ratios, 2021 to 2025 |
| `Outputs/TotalReturnSummary.csv` | Price, dividend and total return for all 5 companies |
| `Outputs/CompanySnapshots.csv` | One-row summary per company |
| `Outputs/*.png` | Charts |

![Peer ratios](Outputs/PeerRatios2025.png)
![Price growth](Outputs/PriceGrowthVsPeers.png)

## What I found

- VHR's news flow focuses on **store operations and customer value**, which matches its low-cost strategy.
- VHR has a **low margin (10%) but high ROE (18%)**, the second best in the group.
- Over 5 years VHR returned about **27% from price and 17% from dividends, about 44% in total**. That ranks 4th of 5, with similar volatility to peers.
