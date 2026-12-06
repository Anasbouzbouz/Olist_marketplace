WITH dates AS (
    SELECT
        MIN(order_purchase_timestamp)::date AS min_date,
        MAX(order_estimated_delivery_date)::date AS max_date
    FROM {{ ref('stg_orders') }}
),

calendar AS (
    SELECT
        generate_series(
            min_date,
            max_date,
            INTERVAL '1 day'
        )::date AS full_date
    FROM dates
)

SELECT
    TO_CHAR(full_date, 'YYYYMMDD')::INTEGER AS date_key,
    full_date,
    EXTRACT(DAY FROM full_date)::INTEGER AS day,
    EXTRACT(MONTH FROM full_date)::INTEGER AS month,
    EXTRACT(QUARTER FROM full_date)::INTEGER AS quarter,
    EXTRACT(YEAR FROM full_date)::INTEGER AS year,
    TO_CHAR(full_date, 'Day') AS day_name,
    TO_CHAR(full_date, 'Month') AS month_name

FROM calendar
