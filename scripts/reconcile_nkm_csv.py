from pathlib import Path
import pandas as pd

root_dir = Path(__file__).resolve().parents[1]
raw_path = root_dir / "data" / "raw" / "NKM_Business_Planning_Reporting_Dummy_Dataset.csv"
clean_path = root_dir / "data" / "processed" / "NKM_Cleaned_Dataset.csv"

raw = pd.read_csv(raw_path)
clean = pd.read_csv(clean_path)

# Ensure row counts and Month ordering match before row-by-row comparison
assert len(raw) == len(clean) == 96, "Raw and cleaned row counts do not match expected 96 rows."
assert (raw["Month"].values == clean["Month"].values).all(), "Month ordering changed between raw and cleaned datasets."

# Build side-by-side comparison table
comp = pd.DataFrame({
    "Month": raw["Month"],
    "Dept_raw": raw["Department"],
    "Dept_clean": clean["Department"],
    "Expense_raw": raw["Actual_Expense_Rp"],
    "Expense_clean": clean["Actual_Expense_Rp"],
    "KPI_raw": raw["KPI_Score"],
    "KPI_clean": clean["KPI_Score"]
})

# 1. Missing Actual_Expense_Rp rows imputed with department median
print("=== 1. MISSING VALUES -> MEDIAN ===")
missing_rows = comp[comp["Expense_raw"].isna()]
print(missing_rows[["Month", "Dept_raw", "Expense_raw", "Expense_clean"]])

# 2. Standardized Department rows
print("\n=== 2. DEPARTMENT STANDARDIZATION ===")
typo_rows = comp[comp["Dept_raw"] != comp["Dept_clean"]]
print(typo_rows[["Month", "Dept_raw", "Dept_clean"]])

# 3. Clamped KPI_Score rows
print("\n=== 3. KPI CAPPING / ADJUSTMENTS ===")
kpi_rows = comp[comp["KPI_raw"] != comp["KPI_clean"]]
print(kpi_rows[["Month", "Dept_raw", "KPI_raw", "KPI_clean"]])

# 4. Capped upper-outlier Actual_Expense_Rp rows (non-null raw values that changed)
print("\n=== 4. EXPENSE OUTLIERS -> MEDIAN ===")
outlier_rows = comp[
    comp["Expense_raw"].notna() & 
    (comp["Expense_raw"] != comp["Expense_clean"])
]
print(outlier_rows[["Month", "Dept_raw", "Expense_raw", "Expense_clean"]])