# 🚲 Bike Sharing Demand Prediction

[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/YOUR_USERNAME/bike-sharing-demand-prediction/blob/main/notebooks/bike_sharing_demand_prediction.ipynb)

Predicting hourly bike rentals for Capital Bikeshare (Washington D.C., 2011–2012) from weather and calendar features.

## Results (chronological 80/20 split)

| Model | RMSE | MAE | R² |
|---|---|---|---|
| Gradient Boosting | **62.5** | **40.5** | **0.920** |
| Random Forest | 70.4 | 45.7 | 0.898 |
| Ridge (baseline) | 133.7 | 97.2 | 0.632 |

![Predictions](images/predictions.png)
![Hourly pattern](images/hourly_pattern.png)

## Approach
1. **EDA** – yearly growth, seasonality, commute peaks on working days, weather effects.
2. **Features** – cyclical encoding of hour/month/weekday, rush-hour flag, temp×humidity; `casual` and `registered` dropped to avoid target leakage.
3. **Evaluation** – chronological split (no shuffling) to avoid look-ahead bias.
4. **Models** – Ridge, Random Forest, HistGradientBoosting; permutation importance on the test set.

## Run it
**Colab:** click the badge above (after replacing `YOUR_USERNAME`). If data isn't found, the notebook prompts you to upload `hour.csv` and `day.csv`.

**Locally:**
```bash
pip install -r requirements.txt
jupyter notebook notebooks/bike_sharing_demand_prediction.ipynb
```

## Structure
```
data/        hour.csv, day.csv, DATASET_README.txt
notebooks/   bike_sharing_demand_prediction.ipynb
images/      saved figures
```

## Data & citation
Fanaee-T, H. & Gama, J. (2013). *Event labeling combining ensemble detectors and background knowledge.* Progress in Artificial Intelligence, 1–15. doi:10.1007/s13748-013-0040-3
