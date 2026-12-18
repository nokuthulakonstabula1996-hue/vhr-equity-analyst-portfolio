# 6 Capstone: Should You Buy VHR?

ValueHub Retail (VHR) is a made up company from the course, and all the numbers are classroom data. This is a learning exercise, not investment advice.

## The question

The market's view on VHR is Hold. The course valuation model says Buy. I used everything from the earlier sections to decide which one I agree with.

My view is that I lean towards Buy, but I'm not very confident. The share is at R44.43, about 13% under the target of R50.21. I also think the valuation uses a risk number that is too high. What holds me back is that VHR makes thin margins and has more debt than the others.

## 1. Is it a good business?

Using the SQL and Python work, this is how VHR looked in 2025:

| | VHR | Average of the other four |
|---|---|---|
| Sales | R41.1bn, second biggest | |
| Sales growth | About 8% every year since 2021 | |
| EBITDA margin | 10% | 15% |
| Return on equity | 18%, second best | 14.4% |
| Debt to equity | 0.93 | 0.60 |
| Net debt to EBITDA | 1.6 times | |
| Operating cash flow compared to profit | 1.57 times | |

VHR sells a lot of goods at low prices and makes small margins. It grows steadily, turns its profit into cash well, and its free cash flow has been positive every year. Its ESG score has gone up every year, from 69 to 77. Its press releases mostly talk about customer value and running the stores well, which matches what the company says it does.

## 2. How has the share done?

Using the R and Python work:

- Over five years the share returned about 44% (27% from the price and 17% from dividends). That is fourth out of five.
- It moves up and down about as much as the others (17.5% a year).
- Its beta from the price history is 0.54, but the valuation uses 0.98. The market only explains about 12% of its daily moves.

## 3. What is it worth?

![Valuation chart](Outputs/ValuationFootballField.png)

Four out of five valuation methods give a value above today's price. Only price to book comes in lower (R29.12), and I don't think book value says much about a shop that earns a high return on equity. The worst case in the valuation (R41.49) is only about 7% below today's price, while the best case (R60.79) is 37% above. So there is more room to go up than down.

The beta point makes a big difference. I worked out the cost of capital again using the beta from the R section:

| | Beta | Cost of equity | WACC | Simple DCF value | Compared to price |
|---|---|---|---|---|---|
| Valuation beta | 0.98 | 14.6% | 12.45% | R42.80 | 4% lower |
| Beta from price history | 0.54 | 12.0% | 10.70% | R58.28 | 31% higher |

The DCF here is a very simple one I did as a check, assuming the cash flow grows 4% a year forever. It is not the full DCF from the course. The answer changes a lot when WACC changes (see Outputs/DCFSensitivity.csv). Even if you meet halfway on beta, the value still comes out above today's share price.

## 4. What machine learning added

- The store model explains 84% of the difference in sales between stores, mostly because of store size. It picked out 10 VHR stores that are selling 14% to 22% less than expected. I would ask management about those, and fixing them could add value.
- The model that tried to guess tomorrow's share price did worse than a plain guess, so my view doesn't depend on timing the market.

## 5. What could go wrong

1. Margins are thin. If the EBITDA margin drops by just 1 percentage point, EBITDA falls by about 10%.
2. VHR has more debt than the others, so higher interest rates would hurt it more.
3. The share has not done well in the past. Its Sharpe ratio is negative and it returned less than most of the others. The market might keep pricing it low.
4. Beta is only an estimate. Using the lower one is my own judgement call.

## 6. My conclusion

I think the numbers support the model's Buy more than the market's Hold, but only a little. VHR grows steadily, earns a good return on equity, turns profit into cash, and I think its risk is being overestimated. The thin margins and the debt are why I'm not more confident.

## How to run it

```bash
python "6 Capstone/CapstoneAnalysis.py"
```

This saves the valuation chart and two CSV files (the beta comparison and the DCF sensitivity table) in the Outputs folder.
