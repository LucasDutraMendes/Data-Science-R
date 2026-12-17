#===============================================================================
# Project: Credit Data Dataset
# Script : 01_Data_Preprocessing.R
# Purpose: Load, preprocess, standardize, and split the Credit Data dataset into
#          training and test sets.
# Author : Lucas Dutra Mendes
#===============================================================================

#===============================================================================
# Packages
#===============================================================================

packages <- c("dplyr", "caTools")

installer <- packages[!packages %in% installed.packages()[, "Package"]]

if (length(installer) > 0) {
  stop("Missing packages: ", paste(installer, collapse = ", "),
       ". Run setup.R from the repository root.")
}

invisible(lapply(packages, library, character.only = TRUE))

#===============================================================================
# Dataset Loading
#===============================================================================

base <- read.csv("00_Credit_Data.csv")

head(base, n = 3)

#===============================================================================
# Dataset Description
#===============================================================================

summary(base)
glimpse(base)

tail(base, n = 3)

#===============================================================================
# Data Wrangling and train/test split
#===============================================================================

base$clientid <- NULL
base$age[!is.na(base$age) & base$age <= 0] <- NA
base$default <- factor(base$default, levels = c(0, 1))
set.seed(1)
split_base <- sample.split(base$default, SplitRatio = 0.75)
training_base <- subset(base, split_base == TRUE)
test_base <- subset(base, split_base == FALSE)

# Fit imputation and standardization on training data only.
for (column in c("age", "income", "loan")) {
  center <- mean(training_base[[column]], na.rm = TRUE)
  if (!is.finite(center)) stop("No observed training values in ", column)
  training_base[[column]][is.na(training_base[[column]])] <- center
  test_base[[column]][is.na(test_base[[column]])] <- center
  spread <- sd(training_base[[column]])
  if (!is.finite(spread) || spread == 0) spread <- 1
  training_base[[column]] <- (training_base[[column]] - center) / spread
  test_base[[column]] <- (test_base[[column]] - center) / spread
}
