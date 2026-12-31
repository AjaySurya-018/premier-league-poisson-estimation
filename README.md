# APM_51431_EP Stats: Homework

We first derive estimators and confidence intervals for a Poisson rate. We then use the 380 matches in the 2017–18 Premier League season to see how well the model fits football scores and whether home and away teams score at different rates.

## Division of work

| Who | Questions | File | Focus |
| --- | --- | --- | --- |
| Ajay | Part 1, Q1–7 | [01-ajay.Rmd](sections/01-ajay.Rmd) | Poisson moments, maximum likelihood, simulation and confidence intervals |
| Ruben | Part 1, Q8–11 | [02-ruben-estimators.Rmd](sections/02-ruben-estimators.Rmd) | Compare estimators and correct the bias of the sample variance |
| Ruben | Part 2, Q1–2 | [03-ruben-season.Rmd](sections/03-ruben-season.Rmd) | League table, points and home versus away plots |
| Shreyas | Part 2, Q3–6 and optional Q7 | [04-shreyas-inference.Rmd](sections/04-shreyas-inference.Rmd) | Fit the model, test for a home advantage and compare Liverpool with Manchester City |

## How we work

Pull the latest changes from `main`, add the original question wording and your solutions in your assigned files, and push those files directly to `main`. Ruben starts Part 2 with its original heading in section 03. Ajay runs `Rscript build.R` to combine the sections into [report.Rmd](report.Rmd) and [report.pdf](report.pdf).

We can work in parallel. Ruben can use the sample mean from Part 1 Q4. Both Part 2 sections can read [the season CSV](season-1718_csv.csv) independently. Shreyas can apply the interval from Part 1 Q7 separately to home goals (`FTHG`) and away goals (`FTAG`).
