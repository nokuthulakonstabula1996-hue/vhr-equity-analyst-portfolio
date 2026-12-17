# =============================================================================
# VHR (ValueHub Retail): return, risk and beta analysis in R
# Author : Thuli
# Data   : data/vhr_peers.db (fictional classroom data, not a real company)
#
# Questions answered
#   1. How much has VHR returned, and how volatile is it?
#   2. How sensitive is VHR to the market (beta)?
#   3. What cost of equity does that imply (CAPM)?
#   4. How does VHR compare with its four peers on risk and return?
#
# Run in RStudio: open this file, set the working directory to the 03_r
# folder (Session > Set Working Directory > To Source File Location), then
# click "Source".
# =============================================================================

# ---- 0. Packages -------------------------------------------------------------
packages <- c("DBI", "RSQLite", "dplyr", "ggplot2")
to_install <- packages[!packages %in% rownames(installed.packages())]
if (length(to_install) > 0) install.packages(to_install)
suppressPackageStartupMessages(invisible(lapply(packages, library, character.only = TRUE)))

dir.create("outputs", showWarnings = FALSE)

# Chart colours: VHR in blue, peers in grey
vhr_blue  <- "#257de0"
peer_grey <- "#b5b5b5"
theme_set(theme_minimal(base_size = 12))

# ---- 1. Load the data --------------------------------------------------------
db_path <- file.path("..", "data", "vhr_peers.db")
if (!file.exists(db_path)) stop("Can't find the database. Set the working directory to 03_r.")

con <- dbConnect(RSQLite::SQLite(), db_path)

# Everything in the database is stored as text, so convert to numbers / dates
prices <- dbReadTable(con, "Share_Prices") %>%
  transmute(
    Date          = as.Date(substr(Date, 1, 10)),
    Ticker,
    Close         = as.numeric(Close),
    Daily_Return  = as.numeric(Daily_Return),
    Market_Return = as.numeric(Market_Return),
    Beta_Assumed  = as.numeric(Beta_Assumption)
  ) %>%
  arrange(Ticker, Date)

assumptions <- dbReadTable(con, "Valuation_Assumptions") %>%
  transmute(Ticker,
            Risk_Free = as.numeric(Risk_Free),
            ERP       = as.numeric(Equity_Risk_Premium))

dbDisconnect(con)

# Quick data checks before trusting any numbers
stopifnot(n_distinct(prices$Ticker) == 5)
stopifnot(!any(weekdays(prices$Date) %in% c("Saturday", "Sunday")))
stopifnot(sum(is.na(prices$Close)) == 0)
cat("Rows loaded:", nrow(prices), " | Date range:",
    format(min(prices$Date)), "to", format(max(prices$Date)), "\n")

risk_free <- assumptions$Risk_Free[assumptions$Ticker == "VHR"]   # 8.75%
erp       <- assumptions$ERP[assumptions$Ticker == "VHR"]         # 6.00%
years     <- as.numeric(max(prices$Date) - min(prices$Date)) / 365.25

# ---- 2. VHR return and risk --------------------------------------------------
vhr <- prices %>%
  filter(Ticker == "VHR") %>%
  mutate(Growth_of_100 = 100 * cumprod(1 + Daily_Return))

vhr_stats <- vhr %>%
  summarise(
    Total_Price_Return = last(Close) / first(Close) - 1,
    CAGR               = (last(Close) / first(Close))^(1 / years) - 1,
    Annual_Return      = mean(Daily_Return) * 252,
    Annual_Volatility  = sd(Daily_Return) * sqrt(252),
    Worst_Day          = min(Daily_Return),
    Best_Day           = max(Daily_Return)
  )
print(round(vhr_stats, 4))

# Maximum drawdown: the biggest fall from a previous peak
vhr <- vhr %>% mutate(Peak = cummax(Close), Drawdown = Close / Peak - 1)
cat("VHR maximum drawdown:", round(100 * min(vhr$Drawdown), 1), "%\n")

# ---- 3. Beta: two ways -------------------------------------------------------
# (a) Formula: beta = covariance(stock, market) / variance(market)
beta_formula <- cov(vhr$Daily_Return, vhr$Market_Return) / var(vhr$Market_Return)

# (b) Regression: Daily_Return = alpha + beta * Market_Return
vhr_model <- lm(Daily_Return ~ Market_Return, data = vhr)
print(summary(vhr_model))

beta_regression <- unname(coef(vhr_model)["Market_Return"])
cat("Beta (formula):", round(beta_formula, 3),
    "| Beta (regression):", round(beta_regression, 3),
    "| Beta assumed in valuation model:", first(vhr$Beta_Assumed), "\n")

# Hypothesis test: is VHR's average daily return different from zero?
print(t.test(vhr$Daily_Return, mu = 0))

# ---- 4. Cost of equity (CAPM) and Sharpe ratio ------------------------------
# CAPM: Ke = risk-free rate + beta x equity risk premium
ke_table <- data.frame(
  Beta_Source    = c("Valuation model (assumed)", "Historical (regression)"),
  Beta           = c(first(vhr$Beta_Assumed), beta_regression),
  Cost_of_Equity = risk_free + c(first(vhr$Beta_Assumed), beta_regression) * erp
)
print(ke_table)

sharpe <- (vhr_stats$Annual_Return - risk_free) / vhr_stats$Annual_Volatility
cat("VHR Sharpe ratio:", round(sharpe, 2), "\n")

# ---- 5. Rolling 1-year beta --------------------------------------------------
# Does VHR's market sensitivity change over time?
window <- 252
vhr$Rolling_Beta <- NA_real_
for (i in window:nrow(vhr)) {
  rows <- (i - window + 1):i
  vhr$Rolling_Beta[i] <- cov(vhr$Daily_Return[rows], vhr$Market_Return[rows]) /
                         var(vhr$Market_Return[rows])
}

# ---- 6. Peer comparison ------------------------------------------------------
peer_summary <- prices %>%
  group_by(Ticker) %>%
  summarise(
    Total_Price_Return = last(Close) / first(Close) - 1,
    Annual_Return      = mean(Daily_Return) * 252,
    Annual_Volatility  = sd(Daily_Return) * sqrt(252),
    Beta_Assumed       = first(Beta_Assumed),
    Beta_Historical    = cov(Daily_Return, Market_Return) / var(Market_Return),
    Correlation        = cor(Daily_Return, Market_Return),
    .groups = "drop"
  ) %>%
  mutate(
    Ke_Assumed    = risk_free + Beta_Assumed * erp,
    Ke_Historical = risk_free + Beta_Historical * erp,
    Sharpe        = (Annual_Return - risk_free) / Annual_Volatility
  ) %>%
  arrange(desc(Total_Price_Return))

print(peer_summary, width = Inf)
write.csv(peer_summary, "outputs/peer_risk_return_summary.csv", row.names = FALSE)
write.csv(ke_table, "outputs/vhr_cost_of_equity.csv", row.names = FALSE)

# ---- 7. Charts ---------------------------------------------------------------
p1 <- ggplot(vhr, aes(Date, Close)) +
  geom_line(colour = vhr_blue, linewidth = 0.8) +
  labs(title = "VHR share price, 2021 to 2025", x = NULL, y = "Closing price (R)")
ggsave("outputs/vhr_price.png", p1, width = 8, height = 4, dpi = 150, bg = "white")

p2 <- ggplot(vhr, aes(Market_Return, Daily_Return)) +
  geom_point(colour = vhr_blue, alpha = 0.35, size = 1.5) +
  geom_smooth(method = "lm", se = FALSE, colour = "black", linewidth = 0.8) +
  labs(title = sprintf("VHR vs market daily returns: beta = %.2f, R-squared = %.2f",
                       beta_regression, summary(vhr_model)$r.squared),
       x = "Market daily return", y = "VHR daily return")
ggsave("outputs/vhr_beta_scatter.png", p2, width = 7, height = 5, dpi = 150, bg = "white")

p3 <- ggplot(filter(vhr, !is.na(Rolling_Beta)), aes(Date, Rolling_Beta)) +
  geom_line(colour = vhr_blue, linewidth = 0.8) +
  geom_hline(yintercept = first(vhr$Beta_Assumed), linetype = "dashed") +
  annotate("text", x = min(vhr$Date) + 400, y = first(vhr$Beta_Assumed) + 0.05,
           label = "Assumed beta in valuation (0.98)", hjust = 0) +
  labs(title = "VHR rolling 1-year beta", x = NULL, y = "Beta")
ggsave("outputs/vhr_rolling_beta.png", p3, width = 8, height = 4, dpi = 150, bg = "white")

p4 <- ggplot(peer_summary, aes(Annual_Volatility, Annual_Return)) +
  geom_point(aes(colour = Ticker == "VHR"), size = 4) +
  geom_text(aes(label = Ticker), nudge_y = 0.01) +
  scale_colour_manual(values = c(`TRUE` = vhr_blue, `FALSE` = peer_grey), guide = "none") +
  scale_x_continuous(labels = scales::percent, limits = c(0.15, 0.20)) +
  scale_y_continuous(labels = scales::percent) +
  labs(title = "Risk vs return: VHR and peers",
       subtitle = "All five shares have almost the same volatility, so return is what separates them",
       x = "Annualised volatility",
       y = "Annualised return")
ggsave("outputs/peer_risk_return.png", p4, width = 7, height = 5, dpi = 150, bg = "white")

cat("\nDone. Tables and charts saved in 03_r/outputs/\n")
