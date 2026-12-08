# 03_table1.R
# Purpose: Table 1, baseline characteristics by outcome.

library(tidyverse)
library(gtsummary)
library(here)

hf_clean <- readRDS(here("data", "processed", "hf_clean.rds"))
glimpse(hf_clean)

hf_clean |>
  select(outcome, age, sex, ejection_fraction, serum_creatinine,
         serum_sodium, creatinine_phosphokinase, platelets,
         anaemia, diabetes, high_blood_pressure, smoking) |>
  tbl_summary(by = outcome,
              statistic =  list(
              all_continuous() ~ "{median} ({p25}, {p75})",
              all_categorical() ~ "{n} ({p}%)"
              ),
            digits = all_continuous() ~ 1,
            label = list(
              age ~ "Age, years",
              sex ~ "Sex",
              ejection_fraction ~ "Ejection fraction, %",
              serum_creatinine ~ "Serum creatinine, mg/dL",
              serum_sodium ~ "Serum sodium, mEq/L",
              creatinine_phosphokinase ~ "Creatinine phosphokinase, mcg/L",
              platelets ~ "Platelets, kiloplatelets/mL",
              anaemia ~ "Anaemia",
              diabetes ~ "Diabetes",
              high_blood_pressure ~ "High blood pressure",
              smoking ~ "Smoking"
              ),
            value = list(
              anaemia ~ "Yes",
              diabetes ~ "Yes",
              high_blood_pressure ~ "Yes",
              smoking ~ "Yes"
            ),
              missing = "no"
              ) |>
              add_overall() |>
              add_p() |>
              bold_labels()

table1

#Among 299 patients with heart failure, 96 (32%) died during follow-up
#Patients who died were older (median 65 vs 60 years),
#had lower ejection fraction (30% vs 38%)
#higher serum creatinine (1.3 vs 1.0 mg/dL) and 
#lower serum sodium (135.5 vs 137.0 mEq/L) (all p < 0.001, Wilcoxon rank-sum test)
#Sex, diabetes, smoking, anaemia, high blood pressure, 
#creatinine phosphokinase and platelet count did not differ significantly between the groups.
