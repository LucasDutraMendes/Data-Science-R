# Install only the package dependencies declared by the chosen project's scripts.
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) == 1L, args[1] %in% c(
  "Advertising", "Auto-MPG", "Cardiovascular-Disease",
  "Life-Expectancy-Capstone", "Titanic"))
files <- list.files(args[1], pattern = "\\.R$", full.names = TRUE)
packages <- character()
walk <- function(expr) {
  if (!is.call(expr)) return(invisible(NULL))
  if (length(expr) == 3L && identical(expr[[1]], as.name("<-")) &&
      as.character(expr[[2]])[1] %in% c("packages", "Packages", "packs") &&
      is.call(expr[[3]]) && identical(expr[[3]][[1]], as.name("c"))) {
    values <- as.list(expr[[3]])[-1]
    if (all(vapply(values, is.character, logical(1)))) {
      packages <<- c(packages, unlist(values, use.names = FALSE))
    }
  }
  if (length(expr) >= 2L && as.character(expr[[1]])[1] %in% c("library", "require")) {
    if (is.name(expr[[2]]) || is.character(expr[[2]])) packages <<- c(packages, as.character(expr[[2]]))
  }
  if (length(expr) == 3L && identical(expr[[1]], as.name("::"))) {
    packages <<- c(packages, as.character(expr[[2]]))
  }
  for (item in as.list(expr)[-1]) tryCatch(walk(item), error = function(e) NULL)
  invisible(NULL)
}
for (file in files) {
  for (expr in parse(file = file)) walk(expr)
}
# Optional packages used by modelling and visualization helpers.
if (args[1] %in% c("Advertising", "Auto-MPG", "Life-Expectancy-Capstone", "Titanic", "Cardiovascular-Disease")) {
  packages <- c(packages, "huxtable", "tidygraph", "ggraph")
}
packages <- sort(unique(packages))
missing <- setdiff(packages, rownames(installed.packages()))
message("Installing: ", paste(missing, collapse = ", "))
if (length(missing)) install.packages(missing)
stopifnot(all(packages %in% rownames(installed.packages())))
