{{ config(
    materialized='incremental',
    unique_key='order_id'
)}}

SELECT
    order_id,
    product,
    amount,
    amount * 0.15 As tax,
    amount * 1.15 AS total_amount
FROM {{ ref('stg_orders') }}


{% if is_incremental() %}
WHERE order_id > (SELECT MAX(order_id) FROM {{ this}})
{% endif %}