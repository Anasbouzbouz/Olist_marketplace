
SELECT
    order_id,
    order_id AS order_key,
    customer_id AS customer_key,

    TO_CHAR(order_purchase_timestamp::date, 'YYYYMMDD')::INTEGER
        AS purchase_date_key,

    TO_CHAR(order_approved_at::date, 'YYYYMMDD')::INTEGER
        AS approval_date_key,

    TO_CHAR(order_delivered_carrier_date::date, 'YYYYMMDD')::INTEGER
        AS carrier_date_key,

    TO_CHAR(order_delivered_customer_date::date, 'YYYYMMDD')::INTEGER
        AS delivered_date_key,

    TO_CHAR(order_estimated_delivery_date::date, 'YYYYMMDD')::INTEGER
        AS estimated_date_key,

    delivery_days,
    delay_days,
    is_on_time,
    1 AS order_count,

    order_status

FROM {{ ref('int_orders_delivery') }}
