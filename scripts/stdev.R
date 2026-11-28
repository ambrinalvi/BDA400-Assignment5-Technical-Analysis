# BDA400 A05 | Ambrin Alvi | stdev.R
stdev <- function(data) {
  validate_series(data)
  mean_value <- sum(data) / length(data)
  diff_values <- data - mean_value
  squared_diff <- diff_values * diff_values
  variance <- sum(squared_diff) / length(data) # Population denominator n, not n-1
  standard_deviation <- sqrt(variance)
  return(standard_deviation)
}
