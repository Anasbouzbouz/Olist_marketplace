-- SELECT
--     order_id,
--     product_id,
--     seller_id,
--     price,
--     freight_value
-- FROM {{ source('Olist_marketplace_raw', 'order_items') }}


SELECT
    order_id,
    order_item_id,
    product_id,
    seller_id,

    CAST(price AS NUMERIC(12,2)) AS price,
    CAST(freight_value AS NUMERIC(12,2)) AS freight_value

FROM {{ source('Olist_marketplace_raw', 'order_items') }}
