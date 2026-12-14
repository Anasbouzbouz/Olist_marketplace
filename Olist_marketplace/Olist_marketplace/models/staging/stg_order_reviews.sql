WITH distinct_reviews AS (
    SELECT DISTINCT *
    FROM {{ source('Olist_marketplace_raw', 'order_reviews') }}
)

SELECT
    review_id,
    order_id,
    review_score,
    CAST(review_creation_date AS TIMESTAMP) AS review_creation_date,
    CAST(review_answer_timestamp AS TIMESTAMP) AS review_answer_timestamp
FROM distinct_reviews
