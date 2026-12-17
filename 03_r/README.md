# 03 · R: Return, risk and beta analysis

> **Data note:** All data is fictional classroom content from *The Expanded Equity Analyst Skillset* course. It does not describe any real company.

## What this section does

[`vhr_returns_analysis.R`](vhr_returns_analysis.R) uses daily share prices (2021 to 2025) to measure VHR's return, risk and market sensitivity, then compares it with four peers.

| Step | Technique |
|---|---|
| Load and check data | `DBI` and `RSQLite`, type conversion, `stopifnot()` checks |
| Return and risk | Total return, CAGR, annualised volatility, maximum drawdown |
| Beta two ways | Covariance/variance formula and `lm()` regression (they match) |
| Hypothesis test | `t.test()`: is the average daily return different from zero? |
| Cost of equity | CAPM with the assumed beta vs the historical beta |
| Rolling beta | 1-year rolling window, to see if risk changes over time |
| Peer comparison | `dplyr` `group_by()` and `summarise()` across 5 companies |
| Charts | `ggplot2`: price, beta scatter, rolling beta, risk vs return |

## How to run it

1. Open `vhr_returns_analysis.R` in **RStudio**.
2. Go to *Session > Set Working Directory > To Source File Location*.
3. Click **Source**. Missing packages install automatically.

## Key results (VHR)

| Metric | Value |
|---|---|
| 5-year price return | 27.0% (CAGR 4.9%) |
| Annualised volatility | 17.5% |
| Maximum drawdown | -25.7% |
| Historical beta (regression) | **0.54** (R² = 0.12, p < 0.001) |
| Beta assumed in valuation model | 0.98 |
| Cost of equity: assumed beta | 14.6% |
| Cost of equity: historical beta | **12.0%** |
| Sharpe ratio | -0.14 (return below the 8.75% risk-free rate) |

![Beta scatter](outputs/vhr_beta_scatter.png)
![Rolling beta](outputs/vhr_rolling_beta.png)
![Risk vs return](outputs/peer_risk_return.png)

## What I found

- **VHR is less sensitive to the market than the valuation model assumes.** Its historical beta (0.54) is about half the assumed 0.98, and the rolling beta never went above about 0.7. Using the historical beta would cut the cost of equity from 14.6% to 12.0%, which would *raise* the valuation.
- **The market explains only about 12% of VHR's daily moves** (R² = 0.12). Most of its risk is company-specific.
- **The average daily return is not statistically different from zero** (p = 0.42). Five years of returns aren't enough to prove VHR beats cash.
- **Return lagged the risk-free rate**, so the Sharpe ratio is negative. Among peers, only USL and SMT had positive Sharpe ratios.
- **Caution:** beta is an estimate from past data. I treat it as evidence to inform judgement, not as a replacement for the valuation assumption.
