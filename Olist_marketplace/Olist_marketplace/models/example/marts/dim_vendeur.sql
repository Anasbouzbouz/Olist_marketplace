
SELECT
    seller_id AS seller_key,
    seller_city,
    seller_state
FROM {{ ref('stg_sellers') }}
