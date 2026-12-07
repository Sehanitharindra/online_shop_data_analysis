WITH suppliers AS (
    SELECT *
    FROM {{ source('shopping', 'suppliers') }}
)

SELECT
    supplier_id,
    supplier_name,
    contact_name,
    phone_number,
    address,
    email AS contact_email
FROM suppliers