WITH InsuranceAnalysis AS (
    SELECT
        ip.provider_name,
        COUNT(pi.patient_id) AS total_patients
    FROM insurance_provider ip
    JOIN patient_insurance pi
        ON ip.insurance_provider_id = pi.insurance_provider_id
    GROUP BY ip.provider_name
)

SELECT *
FROM InsuranceAnalysis
ORDER BY total_patients DESC
LIMIT 10;