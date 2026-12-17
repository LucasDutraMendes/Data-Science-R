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

# Verify the inverse against the standard Box-Cox forward formula.
source("Auto-MPG/inverse_boxcox.R")
values <- c(0.5, 1, 10, 30)
for (lambda in c(-1, 0, 0.5, 1, 2)) {
  transformed <- if (lambda == 0) log(values) else (values^lambda - 1) / lambda
  stopifnot(isTRUE(all.equal(inverse_boxcox(transformed, lambda), values)))
}
stopifnot(inherits(try(inverse_boxcox(2, -1), silent = TRUE), "try-error"))
