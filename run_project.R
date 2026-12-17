# Execute the numbered scripts in order in one R session.
# Usage from repository root: Rscript run_project.R Advertising
args <- commandArgs(trailingOnly = TRUE)
projects <- c("Advertising", "Auto-MPG", "Cardiovascular-Disease", "Census",
              "Credit-Data", "Life-Expectancy-Capstone", "Titanic")
if (length(args) != 1 || !args[1] %in% projects) {
  stop("Choose one project: ", paste(projects, collapse = ", "))
}
run_project <- function(project) {
  old <- getwd()
  on.exit(setwd(old), add = TRUE)
  setwd(project)
  scripts <- sort(list.files(pattern = "^[0-9].*\\.R$"))
  for (script in scripts) {
    message("Running ", project, "/", script)
    source(script, local = .GlobalEnv, print.eval = TRUE)
  }
}
run_project(args[1])
