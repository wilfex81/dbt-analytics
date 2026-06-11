SELECT
    order_id,
    product,
    amount,
    amount * 0.15 AS tax,
    amount * 1.15 AS total_amount
FROM {{ ref('stg_orders') }}