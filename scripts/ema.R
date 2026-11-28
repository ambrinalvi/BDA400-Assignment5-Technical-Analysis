# BDA400 A05 | Ambrin Alvi | ema.R
ema <- function(data, period) {
  validate_series(data); validate_period(period)
  multiplier <- 2 / (period + 1)
  ema_values <- numeric(length(data))
  ema_values[1] <- data[1] # Seed at first observation per supplied pseudocode
  if (length(data) >= 2L) for (i in 2:length(data)) {
    ema_values[i] <- (data[i] - ema_values[i - 1L]) * multiplier + ema_values[i - 1L]
  }
  return(ema_values)
}
