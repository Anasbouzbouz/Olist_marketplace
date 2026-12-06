SELECT
    review_id,
    order_id,
    order_id AS order_key,
    customer_id AS customer_key,

    TO_CHAR(
        review_creation_date::date,
        'YYYYMMDD'
    )::INTEGER AS review_date_key,

    review_score,
    1 AS review_count

FROM {{ ref('int_order_reviews_enriched') }}

WHERE review_score IS NOT NULL
