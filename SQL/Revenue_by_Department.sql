WITH DepartmentRevenue AS (
    SELECT
        dep.department_name,
        SUM(b.total_amount) AS revenue
    FROM department dep
    JOIN admission a
        ON dep.department_id = a.department_id
    JOIN billing b
        ON a.admission_id = b.admission_id
    GROUP BY dep.department_name
)

SELECT *
FROM DepartmentRevenue
ORDER BY revenue DESC;