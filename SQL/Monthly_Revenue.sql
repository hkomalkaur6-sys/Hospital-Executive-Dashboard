WITH MonthlyRevenue AS (
    SELECT
        DATE_TRUNC('month', a.admission_date) AS month,
        SUM(b.total_amount) AS revenue
    FROM admission a
    JOIN billing b
        ON a.admission_id = b.admission_id
    GROUP BY DATE_TRUNC('month', a.admission_date)
)

SELECT *
FROM MonthlyRevenue
ORDER BY month;