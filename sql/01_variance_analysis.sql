WITH dept_summary AS (
    SELECT
        Department,
        SUM(Budget_Target_Rp)  AS Total_Budget,
        SUM(Actual_Expense_Rp) AS Total_Actual,
        SUM(Total_Revenue_Rp)  AS Total_Revenue,
        AVG(KPI_Score)         AS Avg_KPI
    FROM cleaned_dataset
    GROUP BY Department
)
SELECT
    Department,
    ROUND(Total_Budget, 0)  AS Total_Budget_Rp,
    ROUND(Total_Actual, 0)  AS Total_Actual_Rp,
    ROUND(Total_Actual - Total_Budget, 0) AS Variance_Rp,
    ROUND((Total_Actual - Total_Budget) * 100.0 / Total_Budget, 2) AS Variance_Pct,
    ROUND(Total_Actual * 100.0 / Total_Budget, 2) AS Budget_Utilization_Pct,
    ROUND(Total_Revenue, 0) AS Total_Revenue_Rp,
    ROUND(Total_Revenue / NULLIF(Total_Actual, 0), 2) AS Revenue_Expense_Ratio,
    ROUND(Avg_KPI, 2) AS Avg_KPI,
    CASE
        WHEN Total_Actual > (
            SELECT AVG(x)
            FROM (SELECT SUM(Actual_Expense_Rp) AS x FROM cleaned_dataset GROUP BY Department)
        )
        AND Avg_KPI < (SELECT AVG(KPI_Score) FROM cleaned_dataset)
        THEN 'RED FLAG'
        ELSE 'OK / JUSTIFIED'
    END AS Flag
FROM dept_summary
ORDER BY Variance_Rp DESC;