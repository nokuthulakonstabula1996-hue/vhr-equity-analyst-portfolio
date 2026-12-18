# 3 R: Returns, Risk and Beta

The data used here was made up for the course.

In this part I used R to look at VHR's daily share prices from 2021 to 2025. I wanted to know how much the share made, how much it moved around, and how closely it follows the market. Then I compared it with the other four companies.

Everything is in one script, VHRReturnsAnalysis.R. It:

- loads the share prices from the database and checks them
- works out total return, yearly growth, volatility and the biggest drop
- works out beta in two ways (a formula and a regression) to show they give the same answer
- tests if the average daily return is really different from zero
- works out the cost of equity with the beta the valuation uses and with the beta from the share price history
- looks at how beta changed over time, one year at a time
- compares all five companies
- saves four charts in the Outputs folder

## How to run it

1. Open VHRReturnsAnalysis.R in RStudio.
2. Click Session, then Set Working Directory, then To Source File Location.
3. Click Source. If any packages are missing, the script installs them.

## Results for VHR

| | |
|---|---|
| Price return over 5 years | 27% (about 4.9% a year) |
| Volatility | 17.5% a year |
| Biggest drop from a high | 25.7% |
| Beta from share price history | 0.54 |
| Beta used in the valuation | 0.98 |
| Cost of equity with the valuation beta | 14.6% |
| Cost of equity with the history beta | 12.0% |
| Sharpe ratio | Negative (-0.14), because it returned less than the 8.75% risk free rate |

![Beta chart](Outputs/VHRBetaScatter.png)
![Beta over time](Outputs/VHRRollingBeta.png)
![Risk and return](Outputs/PeerRiskReturn.png)

## What I found

- VHR doesn't move with the market as much as the valuation thinks. Its beta from the price history is 0.54, about half of the 0.98 used in the valuation, and it never went above about 0.7 in any year. If you use the lower beta, the cost of equity drops from 14.6% to 12%, and that would push the value of the share up.
- The market only explains about 12% of VHR's daily moves. Most of the movement comes from things specific to VHR.
- Over five years, the average daily return is not clearly different from zero, so I can't say for sure that VHR did better than keeping money in the bank.
- VHR made less than the risk free rate, so its Sharpe ratio is negative. Only USL and SMT had positive ones.
- Beta is only an estimate from the past. I used it to help my thinking, not to replace the number in the valuation.
