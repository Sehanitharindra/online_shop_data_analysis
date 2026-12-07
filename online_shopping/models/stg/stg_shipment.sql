WITH shipments AS (
    SELECT *
    FROM {{ source('shopping', 'shipments') }}
)

SELECT
    shipment_id,
    order_id,
    shipment_date,
    delivery_date,
    carrier,
    tracking_number,
    shipment_status
FROM shipments