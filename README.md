# Business Planning & Reporting Portfolio — PT Nusantara Karya Mandiri (Simulation)

> **Disclaimer:** This project uses a synthetic/simulated dataset for portfolio and educational purposes. All company names, departments, and financial figures are fictional (PT Nusantara Karya Mandiri). No real organization's data is used.

## 📌 Business Context
Simulated case study as a **Business Planning & Reporting Analyst** evaluating 2 years (Jan 2023 – Dec 2024, 96 records = 24 months × 4 departments) of budget, actual expense, revenue, and KPI performance.

Management questions addressed:
1. Are expenditures aligned with the budget?
2. Which department is over-budget?
3. Does higher expense translate into higher revenue?
4. How is KPI achievement?
5. What efficiency recommendations can be made?

## 🛠️ Tech Stack
- **Python** (Pandas, NumPy, Matplotlib, Seaborn)
- **SQL** (SQLite in-memory via `sqlite3`, CTE, Window Function `LAG()`)
- **Jupyter Notebook** (VS Code)
- **Looker Studio** (Interactive Dashboard)
- **AI Assistance** (Executive Summary automation)

## 📂 Project Structure
```text
├── assets/                     # KPI cards & chart PNGs + Looker screenshot
├── data/
│   ├── raw/                    # Raw synthetic dataset
│   └── processed/              # Cleaned & dashboard-ready CSV
├── docs/
│   ├── Business_Questions_Answers.md
│   ├── Cleaning_Log.md
│   ├── Data_Quality_Issue_Log.ipynb
│   ├── Executive_Summary.md
│   ├── Final_Business_Recommendations.md
│   ├── Looker_Studio_Link.md
│   └── Portfolio_Review_Pack.md
├── notebooks/
│   ├── 01_profiling_cleaning.ipynb
│   ├── 02_variance_analysis.ipynb
│   ├── 03_management_dashboard.ipynb
│   └── 04_sql_validation.ipynb
├── sql/
│   ├── 01_variance_analysis.sql
│   └── 02_mom_validation.sql
├── DISCLAIMER.md
├── .gitignore
└── README.md
```

## 🧹 Task 1 — Data Validation & Cleaning
- Preserved raw data (`df_raw = df.copy()`); all 96 rows retained.
- Issues fixed:
  - **3 missing values** in `Actual_Expense_Rp` → median imputation per department.
  - **2 inconsistent department names** (`"Marketing "`, `"marketing"`) → standardized to `Marketing`.
  - **1 invalid KPI** (`108.5` in HR, Oct 2023) → capped at `100.0`.
  - **1 extreme IT outlier** (`Rp 8.75B` in May 2024) → replaced with IT median (`Rp 147.1M`, Q3 + 3×IQR).
- Details: [`docs/Cleaning_Log.md`](docs/Cleaning_Log.md) and [`docs/Data_Quality_Issue_Log.md`](docs/Data_Quality_Issue_Log.md).

## 📊 Task 2 — Budget vs Actual Variance Analysis
- **Total Budget:** Rp 17.55B | **Total Actual:** Rp 17.02B | **Total Variance:** -Rp 528.9M | **Utilization:** 97.0%
- **Total Revenue:** Rp 45.67B | **Average KPI:** 84.78
- Key findings:
  - **Operations:** only cumulatively over-budget (+Rp 75M, 101.11% utilization, 14/24 months), but led revenue (Rp 21.34B) & KPI (88.05).
  - **HR:** lowest budget utilization (91.74%, -Rp 204.1M favorable variance).
  - **Marketing:** high spend (Rp 4.39B) & revenue (Rp 14.20B, 3.24x ratio), but lowest KPI (81.77); flagged for review.
  - **Expense–Revenue correlation:** 0.97 pooled (MoM directional match: 56/77 = 72.7%); correlation ≠ causation.
- Full BQ answers: [`docs/Business_Questions_Answers.md`](docs/Business_Questions_Answers.md).
- SQL cross-validation: [`sql/`](sql/) + [`notebooks/04_sql_validation.ipynb`](notebooks/04_sql_validation.ipynb).

## 📈 Task 3 — Dashboard & Visualizations
### 6 KPI Cards
![KPI Cards](assets/00_kpi_cards.png)

### 5 Mandatory Charts
![Monthly Budget vs Actual](assets/01_monthly_budget_vs_actual.png)
![Expense Variance by Department](assets/02_variance_by_department.png)
![Revenue Trend by Month](assets/03_monthly_revenue_trend.png)
![KPI Performance by Department](assets/04_kpi_by_department.png)
![Department Performance Comparison](assets/05_department_comparison.png)

### Interactive Looker Studio Dashboard
![Looker Dashboard](assets/looker_dashboard_overview.png)  
Link: [`docs/Looker_Studio_Link.md`](docs/Looker_Studio_Link.md)

## 🤖 Task 4 — AI Executive Summary & Recommendations
- Executive Summary (119 words): [`docs/Executive_Summary.md`](docs/Executive_Summary.md)
- Strategic Recommendations: [`docs/Final_Business_Recommendations.md`](docs/Final_Business_Recommendations.md)

## ▶️ How to Run
```bash
pip install pandas numpy matplotlib seaborn jupyter
jupyter notebook notebooks/01_profiling_cleaning.ipynb
```