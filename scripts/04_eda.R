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

# ---- Day 2: boxplots by outcome ----

ggplot(hf_clean, aes(x = outcome, y = age)) +
  geom_boxplot() +
  labs(x = NULL, y = "Age, years")
#improved

ggplot(hf_clean, aes(x = outcome, y = age, fill = outcome)) +
  geom_boxplot(show.legend = FALSE) +
  coord_flip() +
  labs(x = NULL, y = "Age, years") +
  theme_minimal()
#for all variables
hf_clean |>
  select(outcome, age, ejection_fraction, serum_creatinine,
         serum_sodium, creatinine_phosphokinase, platelets) |>
  pivot_longer(-outcome, names_to = "variable", values_to = "value") |>
  ggplot(aes(x = outcome, y = value, fill = outcome)) +
  geom_boxplot(show.legend = FALSE) +
  facet_wrap(~ variable, scales = "free_y") +
  labs(x = NULL, y = NULL) +
  theme_minimal()

#for each patient
ggplot(hf_clean, aes(x = outcome, y = ejection_fraction, fill = outcome)) +
  geom_boxplot(outlier.shape = NA, alpha = 0.5, show.legend = FALSE) +
  geom_jitter(width = 0.15, alpha = 0.4, size = 1) +
  labs(x = NULL, y = "Ejection fraction, %") +
  theme_minimal()

#skewed variables on a long scale
ggplot(hf_clean, aes(x = outcome, y = creatinine_phosphokinase, fill = outcome)) +
  geom_boxplot(show.legend = FALSE) +
  scale_y_log10() +
  labs(x = NULL, y = "Creatinine phosphokinase, mcg/L (log scale)") +
  theme_minimal()

#count the outliers
hf_clean |>
  group_by(outcome) |>
  summarise(
    ef_outliers = length(boxplot.stats(ejection_fraction)$out),
    creat_outliers = length(boxplot.stats(serum_creatinine)$out),
    cpk_outliers = length(boxplot.stats(creatinine_phosphokinase)$out)
  )

ggsave(here("reports", "fig_boxplots_by_outcome.png"), width = 9, height = 6, dpi = 300)

hf_clean |>
  select(outcome, age, ejection_fraction, serum_creatinine,
         serum_sodium, creatinine_phosphokinase, platelets) |>
  pivot_longer(-outcome, names_to = "variable", values_to = "value") |>
  group_by(variable, outcome) |>
  summarise(
    median = median(value),
    q1 = quantile(value, 0.25),
    q3 = quantile(value, 0.75),
    iqr = q3 - q1,
    low_outliers = sum(value < q1 - 1.5 * iqr),
    high_outliers = sum(value > q3 + 1.5 * iqr),
    .groups = "drop"
  ) |>
  print(n = Inf)

hf_clean |>
  group_by(outcome) |>
  summarise(
    n = n(),
    min = min(serum_creatinine),
    q1 = quantile(serum_creatinine, 0.25),
    median = median(serum_creatinine),
    q3 = quantile(serum_creatinine, 0.75),
    max = max(serum_creatinine),
    pct_above_1.5 = round(100 * mean(serum_creatinine > 1.5), 1)
  )

hf_clean |>
  group_by(outcome) |>
  summarise(
    n = n(),
    min = min(ejection_fraction),
    q1 = quantile(ejection_fraction, 0.25),
    median = median(ejection_fraction),
    q3 = quantile(ejection_fraction, 0.75),
    max = max(ejection_fraction),
    pct_40_or_below = round(100 * mean(ejection_fraction <= 40), 1)
  )
