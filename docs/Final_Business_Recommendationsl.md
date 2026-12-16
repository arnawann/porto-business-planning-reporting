# Final Business Recommendations
**Company (Fictional):** PT Nusantara Karya Mandiri (NKM)  
**Period:** January 2023 – December 2024  
**Prepared by:** Business Planning & Reporting Analyst  

---

## 1. Cost Efficiency
- **Maintain overall budget discipline:** Actual Rp 17.02B vs Budget Rp 17.55B (97.0% utilization; favorable variance -Rp 528.9M).
- **Use HR as a budget-control benchmark (not a spending-level benchmark):** HR recorded the lowest utilization (91.74%, -Rp 204.1M). Replicate its approval/monitoring discipline, not its nominal spend, since HR cost structures differ from Marketing/IT.
- **Dynamic monthly controls for Operations:** Instead of a static spending cap, trigger an investigation whenever monthly departmental utilization exceeds **100%**, with escalation if positive variance exceeds **+5%** or persists for 2 consecutive months. Operations was over-budget in 14 of 24 months (+Rp 75M total).

## 2. Revenue Performance
- **Sustain high-return spending:** Total revenue Rp 45.67B; pooled expense–revenue correlation 0.97 (note: correlation ≠ causation; company monthly aggregate corr ~0.793).
- **Protect Operations as revenue engine:** Highest revenue Rp 21.34B (3.12x revenue-to-expense ratio) and highest KPI 88.05.
- **Review Marketing's productivity:** Highest revenue-to-expense ratio 3.24x (Rp 14.20B revenue / Rp 4.39B expense), but this is a productivity proxy—not profit margin or ROI (dataset has no COGS/margin data).

## 3. KPI Achievement
- **Company average KPI: 84.78** (use as historical benchmark, not automatically an official target).
- **KPI dispersion:** Operations 88.05, IT 84.91, HR 84.39, Marketing 81.77 (lowest).
- **Marketing action:** Review the 6–10 high-spend/low-KPI months (depending on threshold; worst Feb 2024 KPI 75.4, expense Rp 197.7M); link campaign/activity spend to KPI milestones and require pre-approval for above-budget initiatives until KPI stabilizes at/above company average (84.78).

## 4. Risk Detection — Early Warning Indicators

| Risk | Early Warning Indicator | Trigger Threshold | Action |
| :--- | :--- | :--- | :--- |
| Operations budget creep | Monthly budget utilization | > 100% utilization, or variance > +5% | Investigate cost drivers; procurement review |
| Marketing KPI weakness | Expense above monthly average & KPI below company benchmark | Expense > 100% of monthly avg budget & KPI < 84.78 | Review activity ROI/productivity and reallocate low-performing spend |
| Data quality risk | Missing values, inconsistent names, KPI out of 0–100, extreme outliers | Any validation failure | Automated validation pipeline before monthly reporting |
| Reporting delay | Monthly dashboard/report availability | Missed reporting deadline | Automated Python/SQL pipeline + Looker Studio refresh |

## 5. Strategic Recommendations for Management
1. **Marketing Cost-Efficiency Audit:** Review anomalous high-spend/low-KPI months, enforce dynamic approval thresholds (utilization/variance %), and tie budget flexibility to KPI improvement.
2. **Dynamic Variance Thresholds:** Apply %-based triggers (e.g., investigate >100% utilization; escalate >+5% variance or 2 consecutive over-budget months) rather than static Rp caps.
3. **Data Governance & Automated Reporting:** Maintain raw-to-cleaned audit trail (`Cleaning_Log.md`), automated validation checks (missing values, KPI range 0–100, outlier detection), and live Looker Studio dashboard for monthly executive review.
4. **Balance Growth vs. Efficiency:** Keep Operations funded as primary revenue driver while tightening procurement controls; replicate HR's budget-control discipline across departments.