SELECT
    r.review_id,
    r.order_id,
    r.review_score,
    r.review_creation_date,
    r.review_answer_timestamp,

    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,

    c.customer_unique_id,
    c.customer_city,
    c.customer_state

FROM {{ ref('stg_order_reviews') }} r

LEFT JOIN {{ ref('stg_orders') }} o
    ON r.order_id = o.order_id

LEFT JOIN {{ ref('stg_customers') }} c
    ON o.customer_id = c.customer_id
