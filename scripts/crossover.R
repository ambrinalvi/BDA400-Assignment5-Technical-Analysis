# BDA400 A05 | Ambrin Alvi | crossover.R
crossover <- function(arr1, arr2) {
  validate_series(arr1); validate_series(arr2)
  if (length(arr1) != length(arr2)) stop("Both arrays should have the same length")
  crossover_signals <- rep(FALSE, length(arr1))
  if (length(arr1) >= 2L) for (i in 2:length(arr1)) {
    crossover_signals[i] <- arr1[i] > arr2[i] && arr1[i-1L] <= arr2[i-1L]
  }
  return(crossover_signals)
}
