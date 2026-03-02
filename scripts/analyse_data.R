# analyze_data.R - EMA analysis for translational psychiatry
library(ggplot2)

# Load your data
ema_data <- read.csv("data/ema_simulated.csv")

# Verify data
cat("Dataset loaded:", nrow(ema_data), "rows,", ncol(ema_data), "columns\n")
print(head(ema_data, 3))

# Logistic regression model
model <- glm(high_risk ~ mood + stress + sleep_hours + social, 
             data = ema_data, 
             family = binomial())

# Model summary
cat("\n=== LOGISTIC REGRESSION RESULTS ===\n")
print(summary(model))

# Odds ratios (easy interpretation)
cat("\n=== ODDS RATIOS (per 1-unit change) ===\n")
odds_ratios <- round(exp(coef(model)), 3)
print(odds_ratios)

# Create coefficient plot
coef_df <- data.frame(
  predictor = names(coef(model))[-1],
  coef = coef(model)[-1],
  odds_ratio = exp(coef(model))[-1]
)

p1 <- ggplot(coef_df, aes(x = reorder(predictor, coef), y = coef)) +
  geom_col(fill = "#4e79a7", width = 0.7, alpha = 0.8) +
  geom_hline(yintercept = 0, linetype = "dashed", color = "gray50", size = 1) +
  coord_flip() +
  labs(
    title = "Logistic Regression Coefficients",
    subtitle = "EMA data: high_risk ~ mood + stress + sleep_hours + social",
    x = "Predictor", 
    y = "Coefficient (log odds)"
  ) +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(hjust = 0.5, face = "bold"))

print(p1)

# Save to scripts/plots/ 
dir.create("scripts/plots", showWarnings = FALSE, recursive = TRUE)
ggsave("scripts/plots/logistic_coefficients.png", p1, width = 8, height = 5, dpi = 300)
cat("\n Plot saved: scripts/plots/logistic_coefficients.png\n")
