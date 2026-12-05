---
title: "data_dictionary"
output: html_document
---

# Data dictionary

Source: Heart Failure Clinical Records dataset (Chicco & Jurman, 2020).

| Variable | Meaning | Type | Units or coding | Analysis role |
|---|---|---|---|---|
| age | Age of the patient | Continuous | years | Baseline exposure and confounder |
| anaemia | Decrease of red blood cells or haemoglobin | Binary | 0 = no, 1 = yes | Baseline exposure |
| creatinine_phosphokinase | Level of the CPK enzyme in the blood | Continuous | mcg/L | Baseline exposure |
| diabetes | Whether the patient has diabetes | Binary | 0 = no, 1 = yes | Baseline exposure |
| ejection_fraction | Percentage of blood leaving the heart at each contraction | Continuous | % | Baseline exposure |
| high_blood_pressure | Whether the patient has hypertension | Binary | 0 = no, 1 = yes | Baseline exposure |
| platelets | Platelets in the blood | Continuous | kiloplatelets/mL | Baseline exposure |
| serum_creatinine | Level of creatinine in the blood | Continuous | mg/dL | Baseline exposure |
| serum_sodium | Level of sodium in the blood | Continuous | mEq/L | Baseline exposure |
| sex | Woman or man | Binary | 0 = woman, 1 = male | Baseline exposure and confounder |
| smoking | Whether the patient smokes | Binary | 0 = no, 1 = yes | Baseline exposure |
| time | Follow-up period | Time | days | Time scale (never a predictor) |
| death_event | Death during the follow-up period | Binary | 0 = censored, 1 = died | Outcome (event indicator) |

## Notes
- Units and coding checked against the Kaggle description and the source paper.
- `sex` coding verified by comparing counts with the paper.
- `time` is follow-up time and is never used as a predictor.