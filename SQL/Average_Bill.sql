WITH DepartmentAverageBill AS (
    SELECT
        dep.department_name,
        ROUND(AVG(b.total_amount),2) AS average_bill
    FROM department dep
    JOIN admission a
        ON dep.department_id = a.department_id
    JOIN billing b
        ON a.admission_id = b.admission_id
    GROUP BY dep.department_name
)

SELECT *
FROM DepartmentAverageBill
ORDER BY average_bill DESC;