WITH products AS (
    SELECT *
    FROM {{ source('shopping', 'products') }}
)

SELECT
    product_id,
    product_name,
    category,
    price::DECIMAL(10, 2) AS price,
    supplier_id
FROM products