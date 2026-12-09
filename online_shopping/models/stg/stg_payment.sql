WITH payment AS (
    SELECT *
    FROM {{ source('shopping', 'payments') }}
)

SELECT
    payment_id,
    order_id,
    payment_method,
    amount::DECIMAL(10, 2) AS amount,
    transaction_status
FROM payment