WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT( DISTINCT order_id) AS total_orders,
        SUM(total_price) AS total_spent
    FROM
        {{ ref('stg_orders') }}
    GROUP BY
        customer_id
),
customer_info AS (
    SELECT
        customer_id,
        first_name,
        last_name,
        email,
        address,
        phone_number
    FROM
        {{ ref('stg_customers') }}
)

SELECT
    ci.customer_id,
    ci.first_name,
    ci.last_name,
    ci.email,
    ci.address,
    ci.phone_number,
    COALESCE(co.total_orders, 0) AS total_orders,
    COALESCE(co.total_spent, 0.00) AS total_spent
FROM
    customer_info ci
LEFT JOIN
    customer_orders co ON ci.customer_id = co.customer_id