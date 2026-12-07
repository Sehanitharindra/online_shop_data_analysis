WITH product_orders AS (
    SELECT
        product_id,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(quantity) AS total_quantity_sold,
        SUM(price_at_purchase) AS total_revenue,

        SUM(price_at_purchase) /
            NULLIF(SUM(quantity), 0) AS average_price_over_time

    FROM {{ ref('stg_order_items') }}

    GROUP BY product_id
),

product_info AS (
    SELECT
        product_id,
        product_name,
        category,
        price
    FROM
        {{ ref('stg_products') }}
),

product_reviews AS (
    SELECT
        product_id,
        AVG(rating) AS average_rating,
        COUNT(review_id) AS total_reviews
    FROM
        {{ ref('stg_reviews') }}
    GROUP BY
        product_id
)

SELECT
    pi.product_id,
    pi.product_name,
    pi.category,
    pi.price AS current_price,
    COALESCE(po.average_price_over_time, 0.00) AS average_price_over_time,
    COALESCE(po.total_orders, 0) AS total_orders,
    COALESCE(po.total_quantity_sold, 0) AS total_quantity_sold,
    COALESCE(po.total_revenue, 0.00) AS total_revenue,
    COALESCE(pr.average_rating, 0.0) AS average_rating,
    COALESCE(pr.total_reviews, 0) AS total_reviews
FROM
    product_info pi
LEFT JOIN
    product_orders po ON pi.product_id = po.product_id
LEFT JOIN
    product_reviews pr ON pi.product_id = pr.product_id