SELECT
    seller_id,
    seller_city,
    seller_state
FROM {{ source('Olist_marketplace_raw', 'sellers') }}
