# EMA‑Style Risk Prediction in Translational Psychiatry

Simulates a small cohort (15 participants × 3 days) using **Ecological Momentary Assessment (EMA)‑style data** and fits **logistic regression** to predict binary "high‑risk" status from mood, stress, sleep, and social context.

## Study Design

| Variable     | Range    | Description                          |
|--------------|----------|--------------------------------------|
| mood         | 0–10     | Current mood (higher = better)       |
| stress       | 0–10     | Current stress level                 |
| sleep_hours  | 4–9      | Last night's sleep (hours)           |
| social       | 0–5      | Meaningful social interactions       |
| high_risk    | 0/1      | Binary outcome (1 = high risk)       |

**N = 45 observations** (15 participants × 3 days).

## Logistic Regression Results

**Model**: `high_risk ~ mood + stress + sleep_hours + social`

### Coefficients (log odds)

| Predictor   | Estimate | Std. Error | z value | p‑value |
|-------------|----------|------------|---------|---------|
| mood        | +0.176   | 0.217      | 0.81    | 0.418   |
| **stress**  | **+1.224**| **0.452**  | **2.71**| **0.007**|
| sleep_hours | -0.641   | 0.364      | -1.76   | 0.078   |
| social      | -0.099   | 0.320      | -0.31   | 0.757   |

### Odds Ratios (per 1‑unit increase)

| Predictor   | Odds Ratio | Interpretation |
|-------------|------------|----------------|
| mood        | 1.19       | 19% ↑ odds     |
| **stress**  | **3.40**   | **240% ↑ odds**|
| sleep_hours | 0.53       | 47% ↓ odds     |
| social      | 0.91       | 9% ↓ odds      |

**Key finding**: **Stress has the strongest effect**—each 1‑point increase triples the odds of high‑risk status (OR = 3.40, p = 0.007).

## Files

- `scripts/simulate_ema_data.R`: generates data  
- `scripts/analyze_data.R`: logistic regression + plots  
- `data/ema_simulated.csv`: 45 rows of EMA data  
- `scripts/plots/logistic_coefficients.png`: model visualization  

 
