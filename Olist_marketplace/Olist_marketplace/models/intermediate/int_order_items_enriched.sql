SELECT
    oi.order_id,
    oi.order_item_id,
    oi.product_id,
    oi.seller_id,
    oi.price,
    oi.freight_value,

    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,

    c.customer_unique_id,
    c.customer_city,
    c.customer_state,

    p.product_category_name,
    COALESCE(
        t.product_category_name_english,
        'Unknown'
    ) AS product_category_name_english,
    p.product_weight_g,
    p.product_length_cm,
    p.product_height_cm,
    p.product_width_cm,

    s.seller_city,
    s.seller_state

FROM {{ ref('stg_order_items') }} oi

LEFT JOIN {{ ref('stg_orders') }} o
    ON oi.order_id = o.order_id

LEFT JOIN {{ ref('stg_customers') }} c
    ON o.customer_id = c.customer_id

LEFT JOIN {{ ref('stg_products') }} p
    ON oi.product_id = p.product_id

LEFT JOIN {{ ref('stg_product_category_translation') }} t
    ON p.product_category_name = t.product_category_name

LEFT JOIN {{ ref('stg_sellers') }} s
    ON oi.seller_id = s.seller_id
