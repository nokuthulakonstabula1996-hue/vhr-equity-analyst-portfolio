# 04 · Python: Press releases, ratios and total return

> **Data note:** All data is fictional classroom content from *The Expanded Equity Analyst Skillset* course. The press releases are invented teaching material and are not real company announcements.

## What this section does

The notebook [`vhr_python_analysis.ipynb`](vhr_python_analysis.ipynb) runs top to bottom and covers four steps:

1. **Web scraping practice.** It parses `VHR_press_releases.html` with BeautifulSoup and combines it with press releases from the database.
2. **Text tagging.** It uses simple keyword rules to tag each release by theme (value, operations, growth, digital, ESG).
3. **Financial ratios.** It calculates growth, margins, ROE, cash conversion, leverage and payout for VHR and its peers.
4. **Total shareholder return.** It works out price return plus dividends over 5 years, with a "growth of R100" chart.

Finally, a reusable `company_snapshot(ticker)` function repeats the analysis for any company.

## How to run it

```bash
pip install -r requirements.txt
cd 04_python
jupyter notebook vhr_python_analysis.ipynb
```

## Outputs

| File | Description |
|---|---|
| `outputs/vhr_news_tagged.csv` | All VHR releases with themes and word counts |
| `outputs/vhr_ratios.csv` | VHR ratios, 2021 to 2025 |
| `outputs/total_return_summary.csv` | Price, dividend and total return for all 5 companies |
| `outputs/company_snapshots.csv` | One-row summary per company |
| `outputs/*.png` | Charts |

![Peer ratios](outputs/peer_ratios_2025.png)
![Price growth](outputs/price_growth_vs_peers.png)

## What I found

- VHR's news flow focuses on **store operations and customer value**, which matches its low-cost strategy.
- VHR has a **low margin (10%) but high ROE (18%)**, the second best in the group.
- Over 5 years VHR returned about **27% from price and 17% from dividends, about 44% in total**. That ranks 4th of 5, with similar volatility to peers.
