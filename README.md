# Time Series Analysis with ARIMA

## Overview
This R script performs a time-series analysis on the AirPassengers dataset using ARIMA and SARIMA models. It covers stationarity testing, differencing, model fitting, forecasting, and performance comparison using RMSE.

## What the script does
1. Loads the required R packages.
2. Reads the dataset from a CSV file named `AirPassengers.csv`.
3. Converts the data into a time-series object with monthly frequency.
4. Tests stationarity using the Augmented Dickey-Fuller (ADF) test after different transformations.
5. Plots the original and differenced series to inspect stationarity.
6. Builds a non-seasonal ARIMA model and forecasts the test period.
7. Builds a seasonal ARIMA (SARIMA) model and compares its forecast accuracy.
8. Prints the RMSE values for both models.

## Required R packages
The script uses:
- forecast
- tseries
- ggplot2
- datasets

These packages are installed automatically if they are not already installed.

## Dataset requirement
The script expects the dataset file at:

```r
./AirPassengers.csv
```

Make sure the CSV file is stored in the same folder as the script, or update the file path in the script if needed.

## How to run
Open R or RStudio and run:

```r
source("arimaAirPassengers.R")
```

If needed, set the working directory first:

```r
setwd("path/to/your/project/folder")
```

## Expected output
When the script runs successfully, it will produce:
- time-series plots for differenced data
- ADF test results
- ACF and PACF plots
- ARIMA and SARIMA model summaries
- forecast plots for the test set
- RMSE comparison between the two models

## Notes
- The script uses a simple ARIMA configuration for demonstration purposes.
- The results may vary depending on the chosen order values for the models.
- The dataset should be monthly time series data with a month column and passenger count column.
