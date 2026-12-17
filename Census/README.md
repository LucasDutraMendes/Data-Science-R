# Census Dataset - Classification Models

**Status:** Executed and re-evaluated — December 2026

## Description

This project analyzes income classification using machine learning models in R.

The analysis includes data preprocessing, categorical variable encoding, feature standardization, train/test splitting, and the development and evaluation of multiple classification models.

## Dataset

The Census dataset contains demographic, occupational, and socioeconomic information used to classify individuals according to their income level.

The target variable is:

- Income

Predictors include demographic and socioeconomic characteristics such as:

- Age
- Work Class
- Education
- Marital Status
- Occupation
- Relationship
- Race
- Sex
- Capital Gain
- Capital Loss
- Hours per Week
- Native Country

## Objectives

- Load and explore the Census dataset.
- Check for missing values.
- Encode categorical variables.
- Standardize numerical features.
- Split the dataset into training and test sets.
- Build multiple classification models.
- Evaluate model performance using confusion matrices and accuracy.
- Compare the performance of different classification approaches.

## Repository Structure

```text
Census/
│
├── 01_Data_Preprocessing.R
│   ├── Dataset Loading
│   ├── Dataset Description
│   ├── Missing Value Check
│   ├── Data Wrangling
│   ├── Categorical Variable Encoding
│   ├── Feature Standardization
│   └── Train/Test Split
│
├── 02_Naive_Bayes_Model.R
│   ├── Naive Bayes
│   ├── Prediction
│   ├── Confusion Matrix
│   ├── Model Evaluation
│   └── Conclusion
│
├── 03_Decision_Tree_Model.R
│   ├── Decision Tree
│   ├── Decision Tree Visualization
│   ├── Prediction
│   ├── Confusion Matrix
│   ├── Model Evaluation
│   ├── Pruning
│   └── Conclusion
│
├── 04_Random_Forest_Model.R
│   ├── Random Forest
│   ├── Prediction
│   ├── Confusion Matrix
│   ├── Model Evaluation
│   └── Conclusion
│
└── README.md

```

## Reproduced held-out evaluation

All numbered scripts completed in the GitHub Actions run on 17 December 2026. The confusion matrix uses predicted labels as rows and actual labels as columns; positive class is `1`. This avoids reporting precision as recall. Preprocessing fits scaling and applicable imputation on training data only.

| Model | Accuracy | Balanced accuracy |
|---|---:|---:|
| Naive Bayes | 82.90% | 71.41% |
| Decision Tree | 84.58% | 73.18% |
| Random Forest | 86.32% | 79.21% |

![Held-out classifier comparison](results.svg)

See the [recorded workflow job](https://github.com/LucasDutraMendes/Data-Science-R/actions/runs/50140079218/job/154609888929). Figures are rounded from the recorded metrics and are limited to this seeded split, not external or operational validation. The original Census data was restored byte-for-byte from the Python portfolio (Git blob 4c73efb257f1796b9f4c06c2fce6eb22fd3cef77).

## Run locally

Install packages with the root setup script, then run `Rscript run_project.R Census` from the repository root. See [dataset provenance](../DATASETS.md).

## Author

Lucas Dutra Mendes
