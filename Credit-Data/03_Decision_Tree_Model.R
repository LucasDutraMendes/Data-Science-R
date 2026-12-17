#===============================================================================
# Project: Credit Data - Decision Tree
# Script : 03_Decision_Tree_Model.R
# Purpose: Train and evaluate a Decision Tree classification model
# Author : Lucas Dutra Mendes
#===============================================================================

#===============================================================================
# Packages
#===============================================================================

packages <- c("rpart", "rpart.plot", "caret")

installer <- packages[!packages %in% installed.packages()[, "Package"]]

if (length(installer) > 0) {
  stop("Missing packages: ", paste(installer, collapse = ", "),
       ". Run setup.R from the repository root.")
}

invisible(lapply(packages, library, character.only = TRUE))

#===============================================================================
# Decision Tree Model
#===============================================================================

decision_tree_model <- rpart(
  formula = default ~ .,
  data = training_base)

decision_tree_model

#===============================================================================
# Decision Tree Visualization
#===============================================================================

rpart.plot(decision_tree_model)

#===============================================================================
# Prediction
#===============================================================================

prediction <- predict(
  decision_tree_model,
  newdata = test_base[-4],
  type = "class")

prediction

#===============================================================================
# Confusion Matrix
#===============================================================================

confusion_matrix <- table(
  Prediction = factor(prediction, levels = levels(test_base[, 4])),
  Reference = test_base[, 4])

confusion_matrix

#===============================================================================
# Model Evaluation
#===============================================================================

confusionMatrix(confusion_matrix, positive = "1")

#===============================================================================
# Historical conclusion (before preprocessing correction; rerun for updated metrics)
#===============================================================================

# The Decision Tree model achieved an accuracy of approximately 97.0%
# on the test dataset.
