# BDA400 A05 | Ambrin Alvi | linreg.R
linreg <- function(regressionSource, regressionLength, regressionOffset) {
  validate_series(regressionSource)
  validate_period(regressionLength, "regressionLength")
  if (!is.numeric(regressionOffset) || length(regressionOffset) != 1L ||
      !is.finite(regressionOffset) || regressionOffset < 0 ||
      regressionOffset != floor(regressionOffset)) stop("regressionOffset must be a nonnegative integer")
  n <- length(regressionSource)
  if (regressionLength > n) stop("regressionLength cannot exceed source length")
  if (regressionOffset >= regressionLength) stop("regressionOffset must be less than regressionLength")
  # Follow supplied pseudocode exactly: window shrinks when offset is positive.
  start_index <- max(1L, n - regressionLength + regressionOffset)
  end_index <- min(n, n - regressionOffset)
  if (start_index > end_index) stop("Offset produces an empty regression window")
  source_subset <- regressionSource[start_index:end_index]
  if (length(source_subset) < 2L) stop("Regression requires at least two points")
  index_values <- seq_along(source_subset)
  mean_index <- sum(index_values) / length(index_values)
  mean_source <- sum(source_subset) / length(source_subset)
  numerator <- sum((index_values - mean_index) * (source_subset - mean_source))
  denominator <- sum((index_values - mean_index)^2)
  slope <- numerator / denominator
  intercept <- mean_source - slope * mean_index
  predicted_values <- slope * index_values + intercept
  result <- list(slope = slope, intercept = intercept, predicted_values = predicted_values)
  return(result)
}
