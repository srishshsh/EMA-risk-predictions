# =============================================================================
# PURPOSE: Simulate EMA‑style data for translational psychiatry project
# =============================================================================

# Set seed for reproducibility
set.seed(123)

# Number of participants and days
n_participants <- 15
n_days         <- 3
n_obs          <- n_participants * n_days  # total observations

cat("Creating", n_obs, "rows of data...\n")

# Generate participant IDs and days
participants <- rep(1:n_participants, each = n_days)
days         <- rep(1:n_days, times = n_participants)

# Create data frame
ema_data <- data.frame(
  participant_id = participants,
  day            = days
)

cat("Base structure created:\n")
print(head(ema_data))

# ==============================================================================
# SIMULATE VARIABLES (one by one, with checks)
# ==============================================================================

# 1. MOOD (0–10)
cat("\nSimulating mood...\n")
mood_raw <- rnorm(n_obs, mean = 5, sd = 2)
mood     <- pmin(pmax(mood_raw, 0), 10)
ema_data$mood <- round(mood, 1)
cat("Mood range:", range(ema_data$mood), "\n")

# 2. STRESS (0–10)
cat("\nSimulating stress...\n")
stress_raw <- rnorm(n_obs, mean = 5.5, sd = 2)
stress     <- pmin(pmax(stress_raw, 0), 10)
ema_data$stress <- round(stress, 1)
cat("Stress range:", range(ema_data$stress), "\n")

# 3. SLEEP_HOURS (4–9)
cat("\nSimulating sleep_hours...\n")
sleep_hours_raw <- runif(n_obs, min = 4, max = 9)
ema_data$sleep_hours <- round(sleep_hours_raw, 1)
cat("Sleep range:", range(ema_data$sleep_hours), "\n")

# 4. SOCIAL (0–5)
cat("\nSimulating social...\n")
social_raw <- runif(n_obs, min = 0, max = 5)
ema_data$social <- round(social_raw, 0)
cat("Social range:", range(ema_data$social), "\n")

# 5. HIGH_RISK (0/1)
cat("\nSimulating high_risk...\n")
risk_score <- 0.3 * ema_data$stress - 0.2 * ema_data$sleep_hours + rnorm(n_obs, 0, 0.5)
risk_prob  <- 1 / (1 + exp(-risk_score))
high_risk  <- ifelse(risk_prob > 0.5, 1, 0)
ema_data$high_risk <- high_risk
cat("High risk proportion:", mean(ema_data$high_risk), "\n")

# ==============================================================================
# SAVE DATA
# ==============================================================================
dir.create("data", showWarnings = FALSE)
write.csv(ema_data, "data/ema_simulated.csv", row.names = FALSE)
cat("\nData saved to data/ema_simulated.csv\n")

# ==============================================================================
# FINAL INSPECTION
# ==============================================================================
cat("\nFinal data preview:\n")
print(head(ema_data))
cat("\nFinal data summary:\n")
print(summary(ema_data))
