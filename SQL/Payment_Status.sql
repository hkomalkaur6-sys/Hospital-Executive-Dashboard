WITH PaymentSummary AS (
    SELECT
        payment_status,
        COUNT(bill_id) AS total_bills
    FROM billing
    GROUP BY payment_status
)

SELECT *
FROM PaymentSummary
ORDER BY total_bills DESC;