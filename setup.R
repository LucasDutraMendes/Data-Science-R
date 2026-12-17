# Run once from the repository root with Rscript setup.R.
# The project environment is generated locally; no unverified lockfile is supplied.
options(repos = c(CRAN = "https://cloud.r-project.org"))
if (!requireNamespace("renv", quietly = TRUE)) install.packages("renv")
if (!file.exists("renv.lock") && !dir.exists("renv")) renv::init(bare = TRUE, restart = FALSE)
packages <- c("GGally", "PerformanceAnalytics", "ROCR", "Rcpp", "ResourceSelection", "beepr", "caTools", "car", "caret", "cluster", "correlation", "cowplot", "dendextend", "dplyr", "e1071", "factoextra", "fastDummies", "fpc", "ggraph", "ggrepel", "ggstance", "huxtable", "gridExtra", "jtools", "kableExtra", "knitr", "lmtest", "magick", "metan", "nnet", "nortest", "olsrr", "pROC", "plotly", "polynom", "pracma", "psych", "randomForest", "rayshader", "readr", "readxl", "renv", "reshape2", "rgl", "rpart", "rpart.plot", "rqPen", "see", "smotefamily", "sp", "splines", "tidyverse", "tidygraph", "tmap", "visreg")
renv::install(packages)
renv::snapshot(type = "all", prompt = FALSE)
