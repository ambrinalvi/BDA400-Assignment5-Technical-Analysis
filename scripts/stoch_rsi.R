# BDA400 A05 | Ambrin Alvi | stoch_rsi.R
stoch_rsi <- function(data, period, k_period, d_period) {
  validate_series(data); validate_period(period)
  validate_period(k_period, "k_period"); validate_period(d_period, "d_period")
  rsi_values <- rsi(data, period)
  n <- length(rsi_values)
  # Rolling RSI extrema (not whole-series extrema) avoid look-ahead bias.
  raw_k <- rep(NA_real_, n)
  first_k <- period + k_period
  if (first_k > n) stop("Insufficient observations for StochRSI K")
  for (i in first_k:n) {
    window <- rsi_values[(i - k_period + 1L):i]
    low <- min(window); high <- max(window)
    raw_k[i] <- if (high == low) 0 else (rsi_values[i] - low) / (high - low)
  }
  # Instructor describes K as smoothed with SMA(k_period), D with SMA(d_period).
  k_line <- rep(NA_real_, n)
  first_smooth <- first_k + k_period - 1L
  if (first_smooth > n) stop("Insufficient observations for smoothed K")
  for (i in first_smooth:n) k_line[i] <- sum(raw_k[(i-k_period+1L):i]) / k_period
  d_line <- rep(NA_real_, n)
  first_d <- first_smooth + d_period - 1L
  if (first_d > n) stop("Insufficient observations for D")
  for (i in first_d:n) d_line[i] <- sum(k_line[(i-d_period+1L):i]) / d_period
  result <- list(k_line = k_line, d_line = d_line)
  return(result)
}
