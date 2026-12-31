# Data Quality Issue Log — PT Nusantara Karya Mandiri (Simulation)

- **Source:** `data/raw/NKM_Business_Planning_Reporting_Dummy_Dataset.csv` (96 rows)
- **Stage:** Post-profiling audit (prior to `Cleaning_Log.md` execution)

## Passed Checks
- Nominal columns (`Budget_Target_Rp`, `Actual_Expense_Rp`, `Total_Revenue_Rp`): `0` rows `<= 0`.

## Issues Found

| ID | Issue | Column | Affected Rows | Scope / Notes | Planned Action |
| :--- | :--- | :--- | :--- | :--- | :--- |
| DQ-01 | Missing values | `Actual_Expense_Rp` | 3 | IT (`2023-06`), Operations (`2024-02`), HR (`2024-11`) | Impute with department median |
| DQ-02 | Category inconsistency | `Department` | 2 | 2 variants modified (out of 3 total forms: "Marketing", "Marketing ", "marketing") to unify as "Marketing" | Trim whitespace & title case |
| DQ-03 | Out-of-range score | `KPI_Score` | 1 | HR (`2023-10`) above `100` | Cap at `100.0` |
| DQ-04 | Extreme outlier | `Actual_Expense_Rp` | 1 | IT (`2024-05`) spike outside IQR | Verify context & replace with IT median |