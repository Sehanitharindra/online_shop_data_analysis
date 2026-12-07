WITH orders AS (
    SELECT *
    FROM {{ source('shopping', 'orders') }}
)

SELECT
    order_id,
    customer_id,
    order_date,
    total_price::DECIMAL(10, 2) AS total_price
FROM orders