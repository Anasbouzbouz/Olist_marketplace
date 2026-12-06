SELECT
    product_category_name,
    product_category_name_english
FROM {{ source('Olist_marketplace_raw', 'product_category_name_translation') }}
