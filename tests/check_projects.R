# Structural checks requiring only base R.
projects <- c("Advertising", "Auto-MPG", "Cardiovascular-Disease", "Census",
              "Credit-Data", "Life-Expectancy-Capstone", "Titanic")
for (project in projects) {
  files <- list.files(project, pattern = "\\.R$", full.names = TRUE)
  stopifnot(length(files) > 0L)
  for (file in files) parse(file = file)
}
parse(file = "setup.R")
parse(file = "run_project.R")
census <- read.csv("Census/00_Census.csv")
credit <- read.csv("Credit-Data/00_Credit_Data.csv")
stopifnot(nrow(census) == 32561L, "income" %in% names(census),
          nrow(credit) == 2000L, all(c("age", "income", "loan", "default") %in% names(credit)))
message("R scripts parsed and dataset contracts verified.")
