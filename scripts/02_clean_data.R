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
table(hf$sex)