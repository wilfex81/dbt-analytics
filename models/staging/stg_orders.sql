SELECT
    order_id,
    product,
    amount
FROM {{ source('raw', 'orders') }}