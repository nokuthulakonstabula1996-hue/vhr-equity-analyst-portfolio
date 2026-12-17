# 06 · Capstone: VHR investment case

> **Data note:** ValueHub Retail (VHR) is a fictional company from *The Expanded Equity Analyst Skillset* course. All figures are classroom data. This is a learning exercise, **not investment advice**.

**Question:** The market consensus on VHR is **Hold**, while the scenario valuation model says **BUY**. Which view does the evidence support?

**My view: lean BUY, with moderate conviction.** At R44.43, the share trades about 13% below the blended target of R50.21. My R work suggests the valuation's risk assumption is too cautious. The main risks are thin margins and above-peer debt.

---

## 1. Business quality (SQL and Python)

| FY2025 | VHR | Peer average |
|---|---|---|
| Revenue | R41.1bn (2nd of 5) | |
| Revenue growth | 8% a year, every year since 2021 | |
| EBITDA margin | 10.0% | 15.0% |
| ROE | 18.0% (2nd of 5) | 14.4% |
| Debt / equity | 0.93 | 0.60 |
| Net debt / EBITDA | 1.6x | |
| Cash conversion (CFO / net income) | 1.57x | |

VHR is a **volume business**: low margins, high turnover, and steady growth. It converts profit into cash well, and free cash flow has been positive every year. Its ESG score has risen every year, from 69 to 77. Its news flow focuses on customer value and store operations, which is consistent with the strategy. *Sources: [02_sql](../02_sql), [04_python](../04_python).*

## 2. Share price performance (R and Python)

- 5-year total return of **about 44%** (27% price plus 17% dividends). That ranks 4th of 5, well behind SMT and USL.
- Volatility of **17.5%**, about the same as peers.
- Historical **beta of 0.54**, against **0.98** assumed in the valuation model. The market explains only 12% of VHR's daily moves.

*Sources: [03_r](../03_r), [04_python](../04_python).*

## 3. Valuation (capstone script)

![Football field](outputs/valuation_football_field.png)

Four of the five valuation points sit above the share price. Only P/B (R29.12) is below, and book value is a weak guide for a high-ROE retailer. The bear case (R41.49) is only about 7% below the current price, while the bull case (R60.79) is 37% above. That is an **asymmetric risk/reward**.

**The beta point matters.** I rebuilt the WACC with the historical beta from R:

| Case | Beta | Cost of equity | WACC | Simple DCF value | vs price |
|---|---|---|---|---|---|
| Assumed beta | 0.98 | 14.6% | 12.45% | R42.80 | -4% |
| Historical beta | 0.54 | 12.0% | 10.70% | R58.28 | +31% |

*The simple DCF is a single-stage check (FCFF × (1+g) / (WACC − g), less net debt) with g = 4%. It is deliberately basic and is not the course's full DCF.* The result is very sensitive to WACC (see [`outputs/dcf_sensitivity.csv`](outputs/dcf_sensitivity.csv)). Even a halfway beta assumption would put value above today's price.

## 4. Machine learning angle

- A random forest explains **84% of store revenue differences**, mainly through store size. It flags 10 VHR stores earning 14% to 22% below expectation. These are questions for management, and possible upside if fixed.
- A model that tried to predict next-day price direction **did worse than guessing**, so the case does not rely on timing.

*Source: [05_machine_learning](../05_machine_learning).*

## 5. Risks to the view

1. **Thin margins.** A 1-point fall in EBITDA margin removes about 10% of EBITDA.
2. **Leverage.** Debt/equity is above peers, so rising interest rates would hurt more.
3. **Weak past returns.** The Sharpe ratio is negative and total return trails peers. The market may keep giving VHR a discount.
4. **Beta is an estimate.** Using historical beta is a judgement call. I use it as evidence, not as a replacement for the house assumption.

## 6. Conclusion

The evidence supports the **model's BUY more than the consensus Hold**, but only modestly. Solid growth, strong ROE, good cash conversion and a likely over-stated cost of equity point to upside. Thin margins and leverage are why conviction stays moderate.

---

### How to reproduce

```bash
python 06_capstone/capstone_analysis.py
```

Outputs: `outputs/valuation_football_field.png`, `outputs/wacc_beta_comparison.csv`, `outputs/dcf_sensitivity.csv`.
