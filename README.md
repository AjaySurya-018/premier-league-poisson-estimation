# Poisson inference for Premier League scores

[Read the PDF](report.pdf) · [View the combined R Markdown](report.Rmd)

**Draft status** — Part 1 Q1–7 is complete. The remaining three section files are placeholders. Part 2 will compare home and away scoring rates across the 380 matches in the 2017–18 Premier League season.

| Owner | Edit | Scope |
|---|---|---|
| Ajay | [01](sections/01-ajay.Rmd) | Part 1 Q1–7, Poisson model, likelihood, simulation and confidence intervals |
| Ruben | [02](sections/02-ruben-estimators.Rmd) | Part 1 Q8–11, moments, risk and bias correction |
| Ruben | [03](sections/03-ruben-season.Rmd) | Part 2 Q1–2, data description, rankings and plots |
| Shreyas | [04](sections/04-shreyas-inference.Rmd) | Part 2 Q3–6 and optional Q7, model assessment and tests |

## Working independently

Update your local main branch before starting. Use a separate branch for your changes and open a pull request when ready. Anyone without write access can work from a fork.

Edit only your section files. Leave out the YAML header because `build.R` adds it once. Start each question with a second-level heading and use unique R chunk labels. Add the Part 2 heading in 03.

The sections run in order in one R session. Use distinct object names and load the CSV in each section that needs it so nobody has to wait for another section. Run from the repository root.

```r
matches <- read.csv("season-1718_csv.csv")
stopifnot(nrow(matches) == 380, !anyNA(matches[c("FTHG", "FTAG")]))
```

Each row is one match. FTHG is the home goal count (rate λ), FTAG is the away goal count (rate μ), and FTR records a home win (H), draw (D) or away win (A). Use 380 observations for each rate. The simulated samples of size 100 in Part 1 are separate from these data.

Ruben can use the sample mean as the extended MLE, with expectation theta and variance theta/n. Q10 uses divisor n, whereas R's var uses n-1. In Part 1 Q4 the sample mean extends the estimator by zero when all observations vanish. The original model excludes zero.

For Part 2 Q5, apply the Part 1 Q7 interval separately to each goal vector. Here `alpha` is the total probability left in both tails, so 0.05 gives a nominal 95% interval.

```r
goal_ci <- function(x, alpha = 0.05) {
  mean(x) + c(-1, 1) * qnorm(1 - alpha/2) * sqrt(mean(x)/length(x))
}
goal_ci(matches$FTHG)
goal_ci(matches$FTAG)
```

Interval overlap alone does not settle the comparison. Explain the test and its assumptions in Q6.

## Build

Run `Rscript build.R` from the repository root with R, knitr, rmarkdown, Pandoc and either pdflatex or Tectonic. This regenerates [report.Rmd](report.Rmd) and [report.pdf](report.pdf). Never edit generated files by hand. Commit section changes separately and let Ajay regenerate the combined files after merging.

For the Tectonic build, Pandoc and Tectonic must be on your PATH. The first run may download LaTeX packages. With a standard LaTeX installation you can also knit the combined Rmd directly.

## Submission checklist

- Confirm all three full names in `build.R`. Only first names are currently included.
- Rebuild after merging, then check the combined Rmd with the supplied CSV alongside it.
- Review equations, figures and code in the PDF. Part 2 Q7 is optional.
- One person uploads the Rmd and PDF to Moodle by January 6 at 23:59 Paris time.

Course references for Part 1 include lecture slides 21–26, PC1 Exercise 7 and PC2 on confidence intervals and normal quantiles.
