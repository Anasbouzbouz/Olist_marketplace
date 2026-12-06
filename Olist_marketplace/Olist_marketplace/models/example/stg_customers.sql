SELECT
    customer_id,
    customer_unique_id,
    customer_city,
    customer_state
FROM {{ source('Olist_marketplace_raw', 'customers') }}
