#Day 4: Load and Inspect the heart failure data
library(tidyverse)

#loads small package for tidying data, we use it for clean_name()
library(janitor) 

hf <- read_csv("data/heart_failure_clinical_records_dataset.csv") |>
  #convert column names to consistent lowercase with underscore, this avoids typing error
  clean_names() 

glimpse(hf)
dim(hf)
names(hf)
head(hf)

summary(hf)

#missing values per column
colSums(is.na(hf))

#Duplicate rows
sum(duplicated(hf))

hf |> 
  summarise(
    age_min = min(age), age_max = max(age),
    ef_min = min(ejection_fraction), ef_max = max(ejection_fraction),
    na_min = min(serum_sodium), na_max = max(serum_sodium)
  )

#How many patience died
hf |>
  count(death_event) |>
  mutate(percent = round(100* n/sum(n), 1))

hf |>
  group_by(death_event) |>
  summarise(
    n = n(),
    median_age = median(age),
    median_ef = median(ejection_fraction),
    median_creatinine = median(serum_creatinine),
    median_time = median(time)
  )

#Building a 2x2 table for anaemia and death event from the real data and testing it
table_anaemia <- table(Anaemia = hf$anaemia, Outcome = hf$death_event)
table_anaemia
# risk of death, no anaemia = 50 / 170 = 0.294 (29.4%)
# risk of death, anaemia    = 46 / 129 = 0.357 (35.7%)
# 
# RR = 0.357 / 0.294 = 1.21
# OR = (46 × 120) / (50 × 83) = 5520 / 4150 = 1.33
#Among the 299 heart failure patients, death occurred in 35.7% of those with anaemia and 29.4% of those without

sum(table_anaemia)
fisher.test(table_anaemia)
#Anaemia was not significantly associated with death during follow-up (OR 1.33, 95% CI 0.79 to 2.23, Fisher's exact p = 0.26).

hf1 |>
  group_by(death_event) |>
  summarise(
    n = n(),
    median_age = median(age),
    median_ef = median(ejection_fraction),
    median_creatinine = median(serum_creatinine),
    median_time = median(time)
  )
