WITH mom AS (
    SELECT
        Department,
        Month,
        Actual_Expense_Rp,
        Total_Revenue_Rp,
        Actual_Expense_Rp - LAG(Actual_Expense_Rp) OVER (
            PARTITION BY Department ORDER BY Month
        ) AS Expense_Diff,
        Total_Revenue_Rp - LAG(Total_Revenue_Rp) OVER (
            PARTITION BY Department ORDER BY Month
        ) AS Revenue_Diff
    FROM cleaned_dataset
)
SELECT
    COUNT(*) AS Total_Expense_Up_Months,
    SUM(CASE WHEN Revenue_Diff > 0 THEN 1 ELSE 0 END) AS Revenue_Also_Up,
    ROUND(
        SUM(CASE WHEN Revenue_Diff > 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        1
    ) AS Pct_Followed
FROM mom
WHERE Expense_Diff > 0;