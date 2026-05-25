# Water-Quality-Regression

Linear regression analysis in R exploring how water temperature predicts dissolved oxygen levels across multiple environmental monitoring sites. Dataset sourced from the U.S. EPA via Data.gov, containing 2,104 observations after cleaning.
What it does

Cleans and renames raw water quality columns using dplyr, parses dates, and extracts a Month variable for seasonal analysis
Fits a multiple linear regression with dummy variables for Site to estimate the shared temperature-oxygen slope while controlling for location-level baseline differences
Loops over each site individually to fit separate regressions, comparing slopes and R-squared values across locations
Builds an expanded multivariate model adding Salinity, pH, and Depth as additional predictors
Produces two ggplot2 visualizations: dissolved oxygen vs. temperature colored by Site (6 regression lines), and the same relationship colored by Month (12 seasonal regression lines)

Key finding
Consistent negative relationship across all sites and seasons: warmer water holds less dissolved oxygen. Site-level R-squared values range from ~0.22 to ~0.45, indicating temperature explains more oxygen variation at some locations than others.
