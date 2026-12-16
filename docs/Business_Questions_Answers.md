# Budget vs Actual Variance Analysis — Business Questions Answers
**Period:** Jan 2023 – Dec 2024 | **Company (Fictional):** PT Nusantara Karya Mandiri

## BQ1 — Department most frequently over-budget?
**Operations** — over budget in **14 of 24 months**, total variance **+Rp 75M (+1.11%)**, utilization **101.11%** (the only department exceeding budget).

## BQ2 — Most efficient department?
**HR** — utilization **91.74%**, variance **-Rp 204.1M (-8.26%)** (highest savings percentage among all departments).

## BQ3 — Largest budget deviation period?
**October 2024, Marketing** — absolute variance of **-Rp 20M** (under-budget deviation).
*(Overall, Operations also has the largest positive/over-budget variance totaling +Rp 75M across the 2-year period, concentrated in 14 months.)*

## BQ4 — Does higher expense follow higher revenue?

**Answer:** Yes, positively on aggregate, with methodological caveats.

- **Pooled Pearson correlation:** **0.97** across 96 department-month rows (scale-sensitive due to different department sizes; aggregated company-level monthly correlation is approximately **0.793**).
- **Month-over-Month (MoM) directional test:**
  - Total department-month transitions: 4 departments × 23 month-to-month changes = **92 transitions**.
  - Transitions where expense increased (`Expense_Diff > 0`): **77 transitions**.
  - Among those 77 expense-up transitions, revenue also increased (`Revenue_Diff > 0`): **56 transitions**.
  - Conditional probability: **P(Revenue ↑ | Expense ↑) = 56 / 77 = 72.7%**.
  - Validation: reproduced via SQL window function `LAG()` in `sql/02_mom_validation.sql` (`Total_Expense_Up_Months = 77`, `Revenue_Also_Up = 56`, `Pct_Followed = 72.7`).
- **Revenue-to-Expense ratio:** Marketing 3.24x, Operations 3.12x, IT 2.01x, HR 1.33x (proxy for revenue productivity, not profit margin/ROI).
- **Caveat:** Correlation does not establish causation.

## BQ5 — Any department with high expense but low KPI?

**Answer:** Yes — **Marketing** is flagged, with explicit threshold sensitivity.

- **Primary definition (10 anomaly months):** Marketing rows where:
  1. `Actual_Expense_Rp` > overall mean across all 96 rows (**Rp 177,325,000**), AND
  2. `KPI_Score` < company average (**84.78**).
  - Result: **10 months**.
- **Sensitivity analysis (robustness check):**
  | Threshold Definition | Anomaly Months |
  | :--- | :--- |
  | Global expense mean (Rp 177.3M) & company KPI mean (< 84.78) | **10 months** |
  | Marketing internal expense mean (Rp 182.75M) & company KPI mean (< 84.78) | **8 months** |
  | Marketing internal expense mean (Rp 182.75M) & Marketing KPI mean (< 81.77) | **6 months** |
- **Worst anomaly:** February 2024 — Expense **Rp 197.7M**, KPI **75.4**.
- **Nuance:**
  - Marketing total expense **Rp 4.39B** (Rank 2 > dept avg Rp 4.26B) with revenue **Rp 14.20B** (highest revenue-to-expense ratio 3.24x), but lowest Avg KPI **81.77** (Rank 4 < company avg 84.78).
  - Operations is over-budget (+Rp 75M, 101.11% utilization, 14/24 months) but has highest revenue (Rp 21.34B) and highest KPI (88.05); requires marginal cost-benefit and procurement review rather than blunt cuts.
  - HR is not automatically "most operationally efficient"; it recorded the **lowest budget utilization (91.74%) / highest favorable variance (-8.26%)**.