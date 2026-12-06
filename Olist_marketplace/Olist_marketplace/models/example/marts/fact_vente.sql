
SELECT
    oi.order_id,
    oi.order_item_id,

    oi.order_id AS order_key,
    TO_CHAR(
        oi.order_purchase_timestamp::date,
        'YYYYMMDD'
    )::INTEGER AS date_key,

    oi.customer_id AS customer_key,
    oi.product_id AS product_key,
    oi.seller_id AS seller_key,

    oi.price,
    oi.freight_value,
    1 AS quantity,

    oi.order_status

FROM {{ ref('int_order_items_enriched') }} oi

WHERE oi.order_status NOT IN ('canceled', 'unavailable')
