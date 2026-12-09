WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT( DISTINCT order_id) AS total_orders,
        SUM(total_price) AS total_spent,
        MAX(order_date) AS last_order_date,
        MIN(order_date) AS first_order_date,
        SUM(total_price)/NULLIF(DATEDIFF('day', MIN(order_date), MAX(order_date)), 0) AS average_daily_spent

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
    COALESCE(co.total_spent, 0.00) AS total_spent,
    co.last_order_date,
    co.first_order_date,
    COALESCE(co.average_daily_spent, 0.00)::DECIMAL(10, 2) AS average_daily_spent,
    CASE
        WHEN COALESCE(co.total_orders, 0) = 0 THEN 'Inactive'
        WHEN co.last_order_date < dateadd('month', -6, current_date) THEN 'At Risk'
        WHEN COALESCE(co.total_orders, 0) > 5 THEN 'Loyal'
        ELSE 'New'
    END AS customer_segment
FROM
    customer_info ci
LEFT JOIN
    customer_orders co ON ci.customer_id = co.customer_id