# 04_eda.R
# Purpose: exploratory plots of the heart failure data.

library(tidyverse)
library(here)

hf_clean <- readRDS(here("data", "processed", "hf_clean.rds"))

ggplot(hf_clean, aes(x=age))+
  geom_histogram(binwidth = 5, boundary = 40,
                 fill = "steelblue", colour = "White") +
  labs(title = "Age of Patients", x = "Age , years", y = "Number of Patients")

#binwidth = 5 makes the each bar 5 years wide.
#boundary = 40 makes a bar edge sits at 40

ggplot(hf_clean, aes(x = ejection_fraction)) +
  geom_histogram(binwidth = 5, boundary = 0,
                 fill = "steelblue", colour = "white") +
  labs(title = "Ejection fraction", x = "Ejection fraction, %", y = "Number of patients")

ggplot(hf_clean, aes(x = serum_creatinine)) +
  geom_histogram(binwidth = 0.25, boundary = 0,
                 fill = "steelblue", colour = "white") +
  labs(title = "Serum creatinine", x = "Serum creatinine, mg/dL", y = "Number of patients")

ggplot(hf_clean, aes(x = serum_sodium)) +
  geom_histogram(binwidth = 2, fill = "steelblue", colour = "white") +
  labs(title = "Serum sodium", x = "Serum sodium, mEq/L", y = "Number of patients")

ggplot(hf_clean, aes(x = creatinine_phosphokinase)) +
  geom_histogram(binwidth = 250, boundary = 0,
                 fill = "steelblue", colour = "white") +
  labs(title = "Creatinine phosphokinase", x = "CPK, mcg/L", y = "Number of patients")

ggplot(hf_clean, aes(x = platelets)) +
  geom_histogram(binwidth = 25000, boundary = 0,
                 fill = "steelblue", colour = "white") +
  labs(title = "Platelets", x = "Platelets, kiloplatelets/mL", y = "Number of patients")

hf_clean |>
  select(age, ejection_fraction, serum_creatinine, serum_sodium,
         creatinine_phosphokinase, platelets) |>
  pivot_longer(everything(), names_to = "variable", values_to = "value") |>
  ggplot(aes(x = value)) +
  geom_histogram(bins = 20, fill = "steelblue", colour = "white") +
  facet_wrap(~ variable, scales = "free") +
  labs(x = NULL, y = "Number of patients")

ggsave(here("reports", "fig_histograms.png"), width = 9, height = 6, dpi = 300)
