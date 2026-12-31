# Poisson inference for Premier League scores

We estimate scoring rates and compare home and away goals using the 380 matches from 2017–18.

| Owner | Edit | Scope |
|---|---|---|
| Ajay | [01](sections/01-ajay.Rmd) | Part 1 Q1–7, Poisson model, likelihood, simulation and confidence intervals |
| Ruben | [02](sections/02-ruben-estimators.Rmd) | Part 1 Q8–11, moments, risk and bias correction |
| Ruben | [03](sections/03-ruben-season.Rmd) | Part 2 Q1–2, data description, rankings and plots |
| Shreyas | [04](sections/04-shreyas-inference.Rmd) | Part 2 Q3–6 and optional Q7, model assessment and tests |

## Working independently

Edit only your section files. Start each question with a second-level heading and use unique R chunk labels. Add the Part 2 heading in 03. Load the data independently where needed with `read.csv("season-1718_csv.csv")`. FTHG is home (lambda), FTAG is away (mu). Each rate uses 380 observations.

Ruben can use the sample mean as the extended MLE, with expectation theta and variance theta/n. Q10 uses divisor n, whereas R's var uses n-1. Shreyas can use the following for either goal vector.

```r
goal_ci <- function(x, alpha = 0.05) {
  mean(x) + c(-1, 1) * qnorm(1 - alpha/2) * sqrt(mean(x)/length(x))
}
```

## Build

Run `Rscript build.R` from the repository root with R, knitr, rmarkdown, Pandoc and either pdflatex or Tectonic. This regenerates [report.Rmd](report.Rmd) and [report.pdf](report.pdf). Never edit generated files by hand. Commit section changes separately and let Ajay regenerate the combined files after merging.

The current draft covers Part 1 Q1–7 only. Before submission confirm full names, run a clean build with the CSV alongside the Rmd, and review both outputs. Only the Rmd and PDF go to Moodle.

Course references for Part 1 include lecture slides 21–26, PC1 Exercise 7 and PC2 on confidence intervals and normal quantiles.
