# 05 · Machine learning: Two beginner models

> **Data note:** All data is fictional classroom content from *The Expanded Equity Analyst Skillset* course. It does not describe any real company.

The notebook [`VHRMachineLearning.ipynb`](VHRMachineLearning.ipynb) builds two simple scikit-learn models.

## Part 1: Regression. What drives store revenue?

- **Data:** 500 stores across 5 retailers, with 2025 revenue as the target.
- **Features:** store size, catchment population, income index, competition index, format, mall flag, company.
- **Models:** linear regression and random forest, tested on 25% of stores the model hasn't seen.

| Model | R² (test) | Mean absolute error |
|---|---|---|
| Linear regression | 0.80 | about R70m |
| Random forest | **0.84** | **about R54m** |

**Store size** is by far the biggest driver, followed by company and catchment population. I then used the model to build a **watchlist of VHR stores earning 14% to 22% below their predicted revenue** (`Outputs/VHRStoreWatchlist.csv`).

![Feature importance](Outputs/StoreRevenueFeatureImportance.png)

## Part 2: Classification. Will VHR go up tomorrow?

- **Features:** today's return, market return, 5-day momentum, 20-day volatility.
- **Split by time:** trained on 2021 to 2024 and tested on 2025, with no shuffling.
- **Result:** logistic regression got **47%** right, worse than always guessing "up" (**53%**).

This is the expected answer. Short-term price direction is close to random. ML is more useful for fundamentals, like store revenue, than for timing the market.

## How to run it

```bash
pip install -r requirements.txt
cd "5 Machine Learning"
jupyter notebook VHRMachineLearning.ipynb
```

## What I learned

- Train/test split, and why time series must be split by date, not shuffled
- One-hot encoding of categories
- Comparing a model to a simple baseline before trusting it
- Reading R², MAE, accuracy and a confusion matrix
