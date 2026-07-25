WITH DiseaseCases AS (
    SELECT
        d.disease_name,
        COUNT(a.admission_id) AS total_cases
    FROM disease d
    JOIN admission a
        ON d.disease_id = a.disease_id
    GROUP BY d.disease_name
)

SELECT *
FROM DiseaseCases
ORDER BY total_cases DESC
LIMIT 10;