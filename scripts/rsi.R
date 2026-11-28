# BDA400 A05 | Ambrin Alvi | rsi.R
rsi <- function(data, period) {
  validate_series(data); validate_period(period)
  n <- length(data)
  if (n <= period) stop("RSI needs more than period observations")
  diff_values <- diff(data)
  gains <- pmax(diff_values, 0)
  losses <- pmax(-diff_values, 0)
  avg_gain <- sum(gains[seq_len(period)]) / period
  avg_loss <- sum(losses[seq_len(period)]) / period
  rsi_values <- rep(NA_real_, n)
  # First valid RSI uses the first 'period' price changes.
  for (i in (period + 1L):n) {
    if (i > period + 1L) {
      avg_gain <- (avg_gain * (period - 1L) + gains[i - 1L]) / period
      avg_loss <- (avg_loss * (period - 1L) + losses[i - 1L]) / period
    }
    if (avg_loss == 0 && avg_gain == 0) rsi_values[i] <- 50
    else if (avg_loss == 0) rsi_values[i] <- 100
    else rsi_values[i] <- 100 - 100 / (1 + avg_gain / avg_loss)
  }
  return(rsi_values)
}
