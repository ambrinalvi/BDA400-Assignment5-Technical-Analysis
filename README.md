# BDA400 Assignment 5 — Technical Analysis using R
**Student:** Ambrin Alvi  
**Assignment:** Development Phase (15%)

## Setup
1. Open RStudio, set the working directory to this folder (Session > Set Working Directory > Choose Directory).
2. Run `source("load_indicators.R")` to load all nine functions.
3. Run `source("run_tests.R")` to execute synthetic automated tests.
4. Save actual console results/screenshots after execution. No additional packages are required.

## Important implementation choices
- `sma` returns n-period+1 observations, whereas EMA/MACD return n.
- `stdev` is population standard deviation (divide by n), not `sd()` (n-1).
- `linreg` uses the supplied start/end index pseudocode, so nonzero offsets can shorten the window.
- `rsi` uses Wilder smoothing after an initial mean of period changes; flat series returns 50.
- `stoch_rsi` uses rolling min/max to avoid future-data leakage and smoothed K/D.
- `crossover` and `crossunder` return logical vectors, matching the written formula; the handout's pseudocode instead mentions strings.

## Repository URL
Insert your real GitHub repository URL in the cover document before submission.
