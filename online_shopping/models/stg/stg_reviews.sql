WITH reviews AS (
    SELECT *
    FROM {{ source('shopping', 'reviews') }}
)

SELECT
    review_id,
    product_id,
    customer_id,
    rating::DECIMAL(2, 1) AS rating,
    review_text,
    review_date
FROM reviews