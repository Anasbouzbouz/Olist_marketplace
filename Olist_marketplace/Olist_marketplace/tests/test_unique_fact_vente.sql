SELECT
    order_id,
    order_item_id
FROM {{ ref('fact_vente') }}
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1
