WITH order_items AS (
    SELECT *
    FROM {{ source('shopping', 'order_items') }}
)

SELECT
    order_item_id,
    order_id,
    product_id,
    quantity,
    price_at_purchase::DECIMAL(10, 2) AS price_at_purchase
FROM order_items
