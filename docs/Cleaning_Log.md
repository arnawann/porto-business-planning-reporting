# Cleaning Log — PT Nusantara Karya Mandiri (Simulation)

- **Raw dataset:** `data/raw/NKM_Business_Planning_Reporting_Dummy_Dataset.csv`
- **Cleaned dataset:** `data/processed/NKM_Cleaned_Dataset.csv`
- **Rows preserved:** 96 / 96 rows (raw data untouched via `df_clean = df.copy()`)

## Summary of Changes (Raw → Cleaned)

| Month | Department | Column | Original Value | Cleaned Value | Reason |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 2023-06 | IT | Actual_Expense_Rp | NaN (Missing) | 147,100,000 | Median imputation per department |
| 2024-02 | Operations | Actual_Expense_Rp | NaN (Missing) | 281,800,000 | Median imputation per department |
| 2024-11 | HR | Actual_Expense_Rp | NaN (Missing) | 93,400,000 | Median imputation per department |
| 2023-03 | Marketing | Department | `"Marketing "` (trailing space) | `"Marketing"` | String standardization (trim whitespace) |
| 2024-08 | marketing | Department | `"marketing"` (lowercase) | `"Marketing"` | Department mapping (IT/HR preserved) with title-case fallback |
| 2023-10 | HR | KPI_Score | 108.5 | 100.0 | Capped to valid KPI scale (0–100) |
| 2024-05 | IT | Actual_Expense_Rp | 8,750,000,000 | 147,100,000 | Extreme outlier replaced with department median (Q3 + 3×IQR) |

## Notes
- Missing values were imputed using each department's median (not 0) to avoid distorting monthly variance and utilization calculations.
- The IT outlier in May 2024 (Rp 8.75B) was >10x normal IT monthly spend (~Rp 147M) and flagged via 3xIQR upper bound per department (Q3 + 3.0 x IQR); replaced with IT median to prevent chart distortion while keeping the row.
- Raw dataset remains intact for audit and reconciliation.