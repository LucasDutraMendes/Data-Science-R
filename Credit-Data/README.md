# Credit Data Dataset - Classification Models

Status Executed and re-evaluated — December 2026

## Description

This project applies classification models to the Credit Data dataset to predict
whether a client will default on a loan.

The project covers data preprocessing and the application of Naive Bayes,
Decision Tree, and Random Forest models.

## Dataset

The dataset contains information about clients and their credit characteristics.

Target variable:
- `default`

Main predictors:
- `age`
- `income`
- `loan`

## Objectives

- Preprocess and prepare the dataset for classification.
- Train different classification models.
- Evaluate model performance using a confusion matrix and accuracy.
- Compare the performance of the classification models.

## Repository Structure

```text
Credit-Data/
│
├── 01_Data_Preprocessing.R
├── 02_Naive_Bayes_Model.R
├── 03_Decision_Tree_Model.R
├── 04_Random_Forest_Model.R
│
└── README.md
```

## Reproduced held-out evaluation

All numbered scripts completed in the GitHub Actions run on 17 December 2026. The confusion matrix uses predicted labels as rows and actual labels as columns; positive class is `1`. This avoids reporting precision as recall. Preprocessing fits scaling and applicable imputation on training data only.

| Model | Accuracy | Balanced accuracy |
|---|---:|---:|
| Naive Bayes | 91.60% | 78.06% |
| Decision Tree | 97.00% | 92.96% |
| Random Forest | 98.60% | 95.07% |

![Held-out classifier comparison](results.svg)

See the [recorded workflow job](https://github.com/LucasDutraMendes/Data-Science-R/actions/runs/50140079218/job/154609889278). Figures are rounded from the recorded metrics and are limited to this seeded split, not external or operational validation. 

## Run locally

Install packages with the root setup script, then run `Rscript run_project.R Credit-Data` from the repository root. See [dataset provenance](../DATASETS.md).

## Author

Lucas Dutra Mendes
