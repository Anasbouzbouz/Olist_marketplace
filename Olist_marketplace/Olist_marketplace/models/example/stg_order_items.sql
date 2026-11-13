SELECT
    order_id,
    product_id,
    seller_id,
    price,
    freight_value
FROM {{ source('Olist_marketplace_raw', 'order_items') }}
