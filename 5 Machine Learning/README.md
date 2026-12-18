# 5 Machine Learning: Two Simple Models

The data used here was made up for the course.

The notebook VHRMachineLearning.ipynb has two small models built with scikit-learn.

## Model 1: What drives store sales?

I used all 500 stores from the five companies and tried to predict each store's sales in 2025. The model gets the things you would know before opening a store: its size, how many people live nearby, how wealthy the area is, how much competition there is, the type of store, whether it is in a mall, and which company owns it.

I kept a quarter of the stores aside to test the model on stores it had never seen. I tried two models:

| Model | How much it explains (R²) | Average miss |
|---|---|---|
| Linear regression | 0.80 | about R70m |
| Random forest | 0.84 | about R54m |

Store size matters the most by far. After that comes which company owns the store and how many people live nearby.

I then used the model to find VHR stores that are selling a lot less than expected. There are 10 stores selling between 14% and 22% below what the model predicts. They are in Outputs/VHRStoreWatchlist.csv.

![What drives store sales](Outputs/StoreRevenueFeatureImportance.png)

## Model 2: Will VHR's share price go up tomorrow?

Here I tried to predict whether the share would be up or down the next day, using today's move, the market's move, the last 5 days and how jumpy the share has been lately. I trained on 2021 to 2024 and tested on 2025. With share prices you can't mix up the days, otherwise the model gets to peek at the future.

It got 47% right. Just guessing "up" every day would have got 53%, so the model was worse than a guess. That is pretty much what I expected, because day to day share moves are close to random. It showed me that machine learning is more useful for business questions like store sales than for guessing share prices.

## How to run it

```bash
pip install -r requirements.txt
cd "5 Machine Learning"
jupyter notebook VHRMachineLearning.ipynb
```

## What I learned

- How to split data into a training set and a test set, and why share prices have to be split by date
- How to turn text categories into numbers a model can use
- Why you should always compare a model with a simple guess first
- How to read R², average error, accuracy and a confusion matrix
