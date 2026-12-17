# Data Science with R

Applied statistics and machine learning portfolio in R, with data exploration, regression diagnostics, classification models and analytical documentation.

## Selected project

[Life Expectancy Capstone](Life-Expectancy-Capstone/) — USP/ESALQ postgraduate statistical modeling study using data from 44 cities. Includes data wrangling, OLS, Box-Cox, diagnostic tests, principal component analysis and principal component regression. The analysis documents associations, not causation, and is limited by the small, selected sample.

## Projects

| Project | Focus |
|---|---|
| [Life-Expectancy-Capstone](Life-Expectancy-Capstone/) | Academic capstone — OLS, Box-Cox, PCA and PCR |
| [Advertising](Advertising/) | OLS and variable transformations |
| [Auto-MPG](Auto-MPG/) | Regression and transformation comparison |
| [Cardiovascular-Disease](Cardiovascular-Disease/) | Multinomial GLM and exploratory SMOTE |
| [Census](Census/) | Classification and feature preprocessing |
| [Credit-Data](Credit-Data/) | Naive Bayes, decision trees and random forest |
| [Titanic](Titanic/) | Logistic regression and diagnostics |

## Reproduce locally

From the repository root with R installed:

```bash
Rscript setup.R
Rscript run_project.R Advertising
```

The setup script installs the documented package set into a local renv environment and snapshots resolved versions. Review and commit a validated lockfile separately if desired. A prevalidated lockfile is not supplied. Some visualization packages may require system libraries or an interactive R session.

Run each numbered script in order in the same R session; the project runner establishes the project working directory and shares objects across scripts. Scripts no longer install packages implicitly. The Census dataset is restored from the exact file in the Python portfolio. Automated R checks parse all scripts, verify dataset integrity and run the seven projects in separate jobs. Execution status and installed package-version artifacts are available in [Actions](https://github.com/LucasDutraMendes/Data-Science-R/actions). The workflow records exact installed versions; a cross-platform validated renv lockfile still needs to be generated.

## Validation and data scope

[Census](Census/) and [Credit Data](Credit-Data/) have refreshed held-out classification results from completed GitHub Actions runs, using training-only preprocessing and correctly oriented confusion matrices. All seven projects completed the [17 December 2026 validation workflow](https://github.com/LucasDutraMendes/Data-Science-R/actions/runs/50142172755), including the static and dataset checks. This confirms end-to-end script execution in that environment, not independent validation of every statistical claim or published historical result. Exact installed package versions are available as separate workflow artifacts. See [dataset provenance and license status](DATASETS.md) before reuse. The models are educational and not validated for operational health, credit or personal decisions.

## Author

Lucas Dutra Mendes
