# Heart Failure Survival Analysis

Biostatistics project investigating clinical risk factors associated with
mortality in 299 patients with heart failure, using logistic regression and
survival analysis in R.

## Research question
Among patients with heart failure, which baseline clinical characteristics
are associated with the hazard of death during follow-up?

**Secondary questions**
1. Is ejection fraction associated with death after adjusting for age and
   serum creatinine?
2. Is serum creatinine associated with death after adjusting for age and
   ejection fraction?
3. Do logistic regression (death yes/no) and survival analysis (time to
   death) lead to the same conclusions?

## Data
- Heart Failure Clinical Records dataset (Chicco & Jurman, 2020, *BMC
  Medical Informatics and Decision Making*)
- 299 patients, 13 variables, no missing values or duplicate rows
- Source: Faisalabad Institute of Cardiology and at the Allied Hospital in Faisalabad
(Punjab, Pakistan), during April–December 2015
- Study design: retrospective cohort
- Outcome: `death_event` (1 = died, 0 = censored); follow-up time: `time` (days)
- 96 deaths (32.1%); 203 patients censored (67.9%)

## Statistical analysis plan
1. Data quality checks (missing values, duplicates, implausible values)
2. Table 1: baseline characteristics by outcome
3. Exploratory plots
4. Univariable tests (t-test or Mann-Whitney; chi-square or Fisher's exact)
   with effect sizes and 95% CIs
5. Logistic regression (unadjusted and adjusted odds ratios)
6. Kaplan-Meier curves with log-rank tests
7. Cox proportional hazards regression (adjusted hazard ratios, assumption
   checks)
8. Reproducible report in Quarto

Two-sided significance level 0.05. Effect sizes are reported with 95%
confidence intervals. `time` is the time scale for survival analysis and is
not used as a predictor.

## Limitations (anticipated)
Observational design; single centre; modest sample size and number of
events; no treatment or severity information; possible unmeasured
confounding.

## Tools
R, tidyverse, gtsummary, survival, survminer, Quarto, Git/GitHub

## Repository structure
- `data/`: raw data (not edited)
- `scripts/`: R scripts
- `reports/`: Quarto report

## Status
Work in progress.

