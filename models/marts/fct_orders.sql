SELECT
    product,
    COUNT(order_id) AS total_orders,
    SUM(amount) AS revenue,
    SUM(amount * 0.15) AS tax_collected
FROM {{ ref('int_orders') }}
GROUP BY product