WITH customers AS (
    SELECT *
    FROM {{ source('shopping', 'customers') }}
)

SELECT
    customer_id,
    first_name,
    last_name,
    email,
    address,
    phone_number
FROM customers