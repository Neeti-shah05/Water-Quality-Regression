# -----------------------------------------
# Module 6: Water Quality Analysis
# -----------------------------------------

# Set working directory to the project folder
setwd("C:/Users/neeti/OneDrive/Desktop/NEU/ALY 6010/Shah_Project6")

# Load required libraries
library(dplyr)
library(ggplot2)
library(broom)

# Step 1: Load and inspect the dataset
data <- read.csv("WaterQuality.csv", stringsAsFactors = TRUE)
str(data)
summary(data)

# Step 2: Select relevant variables and clean the dataset
data_clean <- data %>%
  select(Site_Id, Water.Temp...C., Dissolved.Oxygen..mg.L., Read_Date, Salinity..ppt., pH..standard.units., Water.Depth..m.) %>%
  rename(
    Site = Site_Id,
    Temp = Water.Temp...C.,
    Oxygen = Dissolved.Oxygen..mg.L.,
    Date = Read_Date,
    Salinity = Salinity..ppt.,
    pH = pH..standard.units.,
    Depth = Water.Depth..m.
  ) %>%
  filter(!is.na(Site), Site != "", !is.na(Temp), !is.na(Oxygen))

# Convert Site to factor and Date to Date type
data_clean$Site <- as.factor(data_clean$Site)
data_clean$Date <- as.Date(data_clean$Date, format = "%m/%d/%Y")

# Create a 'Month' variable for seasonal trend exploration
data_clean$Month <- format(data_clean$Date, "%m")

# Step 3: Run regression with dummy variables for Site
model_full <- lm(Oxygen ~ Temp + Site, data = data_clean)
summary(model_full)

# Step 4: Scatterplot with multiple regression lines by Site
ggplot(data_clean, aes(x = Temp, y = Oxygen, color = Site)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Dissolved Oxygen vs. Temperature by Site",
    x = "Water Temperature (°C)",
    y = "Dissolved Oxygen (mg/L)"
  ) +
  theme_minimal()

# Step 5: Subset by Site and run individual regressions
sites <- unique(data_clean$Site)
models_list <- list()
summaries_list <- list()

for (site in sites) {
  subset_data <- filter(data_clean, Site == site)
  model <- lm(Oxygen ~ Temp, data = subset_data)
  models_list[[as.character(site)]] <- model
  summaries_list[[as.character(site)]] <- summary(model)
}

# Step 6: Output regression summaries for each Site
for (site in names(summaries_list)) {
  cat("\n--------------------------\n")
  cat("Site:", site, "\n")
  print(summaries_list[[site]])
}

# Step 7: Multivariate model to enhance future analysis
# (For exploratory purposes only)
model_multivar <- lm(Oxygen ~ Temp + Salinity + pH + Depth + Site, data = data_clean)
summary(model_multivar)

# Step 8: Visualization by Month (seasonal impact)
ggplot(data_clean, aes(x = Temp, y = Oxygen, color = Month)) +
  geom_point(alpha = 0.5) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Seasonal Variation: Dissolved Oxygen vs. Temperature",
    x = "Water Temperature (°C)",
    y = "Dissolved Oxygen (mg/L)"
  ) +
  theme_minimal()


