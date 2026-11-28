# BDA400 Assignment 5 | Ambrin Alvi
# Base R only; no external technical-analysis libraries.
# Validate a finite numeric vector and a positive whole-number period.
validate_series <- function(data) {
  if (!is.numeric(data) || !is.atomic(data) || !is.null(dim(data)) ||
      length(data) == 0L || any(!is.finite(data))) {
    stop("data must be a nonempty finite numeric vector")
  }
}
validate_period <- function(period, label = "period") {
  if (!is.numeric(period) || length(period) != 1L || !is.finite(period) ||
      period < 1 || period != floor(period)) {
    stop(paste(label, "must be a positive integer"))
  }
}
