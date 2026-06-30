# PROJECT 3 – TIME SERIES ANALYSIS USING ARIMA
print("Group 15
      11796685	Vyshnavi Gogineni 
      11758576	Mohammed Adeeb Farhan")

# Loading packages (Vyshnavi)
packages = c("forecast", "tseries", "ggplot2", "datasets")

for (p in packages) {
  if (!require(p, character.only = TRUE)) {
    install.packages(p)
    library(p, character.only = TRUE)
  }
}

# Load Time Series
data = read.csv("AirPassengers.csv")
str(data)
colnames(data) = c("Month", "Passengers")
data$Year = as.numeric(substr(data$Month, 1, 4))
data$Month = as.numeric(substr(data$Month, 6, 7))
AP = ts(data$Passengers, start = c(data$Year[1], data$Month[1]), frequency = 12)
head(data)


# TASK1 (Vyshnavi)
adf_check = function(series, name="Series") {
  cat("ADF Test for:", name)
  print(adf.test(series))
}

# Difference 1
AP_diff1 = diff(AP, differences = 1)
autoplot(AP_diff1) + labs(title = "1st Difference of AirPassengers")
adf_check(AP_diff1, "1st Difference")

# Log transform + difference
AP_log = log(AP)
AP_log_diff1 = diff(AP_log, differences = 1)

autoplot(AP_log_diff1) +
  labs(title = "Log + 1st Difference of AirPassengers")

adf_check(AP_log_diff1, "Log + 1st Difference")

# Seasonal differencing
AP_log_diff12 = diff(AP_log_diff1, lag = 12)
autoplot(AP_log_diff12) +
  labs(title = "Log + 1st + Seasonal difference (12 Lag)")
adf_check(AP_log_diff12, "Log + 1st + Seasonal difference")


# TASK 2 — ACF / PACF (Vyshnavi)
Acf(AP_log_diff12, lag.max = 50, main = "ACF of Stationary Series")
Pacf(AP_log_diff12, lag.max = 50, main = "PACF of Stationary Series")

# TASK 3 — NON-SEASONAL ARIMA MODEL (Vyshnavi)
# Splitting inot train/test dataset
train = window(AP, end = c(1960, 6))
test  = window(AP, start = c(1960, 7))

#fit ARIMA using p,d,q (with example p,d,q)
model_ns = arima(train, order = c(2,1,2))
summary(model_ns)

#Forecasting the next 30 values
pred = forecast(model_ns, h = length(test))

#RMSE
rmse = sqrt(mean((pred$mean - test)^2))
cat("RMSE =", rmse)

#Plotting train vs test predictions
autoplot(pred) +
  autolayer(test, series="Actual Test") +
  labs(title="ARIMA Model – Train/Test Prediction")


# TASK 4 — SEASONAL ARIMA (SARIMA) (Farhan)
# Extracting seasonal component
AP_decomp = decompose(AP)
autoplot(AP_decomp)

# ACF/PACF of seasonal component
Acf(AP_decomp$seasonal, lag.max = 50, main = "Seasonal ACF")
Pacf(AP_decomp$seasonal, lag.max = 50, main = "Seasonal PACF")

#Choose (P,Q)
#example seasonal parameters used:
P = 1
D = 1
Q = 1

#fit SARIMA
model_s = arima(train,
                 order = c(2,1,2),
                 seasonal = list(order = c(P,D,Q), period = 12))

summary(model_s)

# Forecast test set
pred_s = forecast(model_s, h = length(test))

# Plot SARIMA predictions
autoplot(pred_s) +
  autolayer(test, series="Actual Test") +
  labs(title="Seasonal ARIMA (SARIMA) – Train/Test Prediction")

# RMSE Comparison
rmse_s = sqrt(mean((pred_s$mean - test)^2))
cat("Seasonal Model RMSE =", rmse_s)

cat("Non-seasonal Model RMSE =", rmse)
