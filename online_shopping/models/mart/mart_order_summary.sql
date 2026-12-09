WITH order_info AS (
    SELECT
        order_id,
        order_date,
        total_price
    FROM
        {{ ref('stg_orders') }}
),

order_payments AS (
    SELECT
        order_id,
        SUM(amount) AS amount_paid
    FROM
        {{ ref('stg_payment') }}
    GROUP BY
        order_id
),

order_shipments AS (
    SELECT
        order_id,
        MAX(shipment_date) AS shipment_date,
        MAX(delivery_date) AS delivery_date
    FROM
        {{ ref('stg_shipment') }}
    GROUP BY
        order_id
)

SELECT
    oi.order_id,
    oi.order_date,
    oi.total_price,
    op.amount_paid,
    os.shipment_date,
    os.delivery_date
FROM
    order_info oi
LEFT JOIN
    order_payments op ON oi.order_id = op.order_id
LEFT JOIN
    order_shipments os ON oi.order_id = os.order_id