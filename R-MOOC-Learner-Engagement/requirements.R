# Install required packages for the project

packages <- c(
  "ProjectTemplate",
  "tidyverse",
  "scales",
  "knitr",
  "rmarkdown",
  "renv"
)

installed <- rownames(installed.packages())

for (package in packages) {
  if (!package %in% installed) {
    install.packages(package)
  }
}
