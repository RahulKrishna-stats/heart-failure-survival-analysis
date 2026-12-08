# 02_clean_data.R
# Purpose: load the raw heart failure data, check it, recode variables,
#          and save an analysis-ready copy.

library(tidyverse)
library(janitor)
library(here)

hf <- read_csv(here("data", "heart_failure_clinical_records_dataset.csv")) |>
  clean_names()

dim(hf) #expect 299  rows and 13 columns 
colSums(is.na(hf)) # Missing values in that column
sum(duplicated(hf)) #Repeated rows


# Data-driven dictionary check
dict_check <- tibble(
  variable   = names(hf),
  type       = map_chr(hf, ~ class(.x)[1]),
  n_missing  = map_int(hf, ~ sum(is.na(.x))),
  n_unique   = map_int(hf, ~ n_distinct(.x)),
  min        = map_dbl(hf, ~ min(.x, na.rm = TRUE)),
  max        = map_dbl(hf, ~ max(.x, na.rm = TRUE))
)

dict_check

table(hf$sex)

hf_clean <- hf |>
  mutate(
    across(c("anaemia", "diabetes", "high_blood_pressure", "smoking"),
           ~ factor(.x, level = c(0,1), labels = c("No", "Yes"))),
    sex = factor(sex, level = c(0,1), labels = c("Female", "Male")),
    outcome = factor(death_event, levels = c(0,1), labels = c("Did not died", "Died"))
  )
glimpse(hf_clean)
table(hf_clean$sex, hf$sex)
table(hf_clean$death_event, hf$death_event)
levels(hf_clean$anaemia)
levels(hf_clean$sex)
levels(hf_clean$outcome)

hf_clean |> 
  summarise(across(c(age, ejection_fraction, serum_creatinine, serum_sodium,
                     creatinine_phosphokinase, platelets, time),
                   list(min = min, max = max)))

#makes a processed folder inside data/
#showWarnings = FALSE stops a warning if it already exists.
dir.create(here("data", "processed"), showWarnings = FALSE)

#stores the data frame exactly as it is, factors and level order included
saveRDS(hf_clean, here("data", "processed", "hf_clean.rds"))

hf_clean <- readRDS(here("data", "processed", "hf_clean.rds"))
