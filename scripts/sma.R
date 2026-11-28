# BDA400 A05 | Ambrin Alvi | sma.R
sma <- function(data, period) {
  validate_series(data); validate_period(period)
  n <- length(data)
  if (period > n) stop("Data length should be greater than or equal to the period")
  sma_values <- numeric(n - period + 1L)
  for (i in seq_along(sma_values)) {
    sma_values[i] <- sum(data[i:(i + period - 1L)]) / period
  }
  return(sma_values)
}
