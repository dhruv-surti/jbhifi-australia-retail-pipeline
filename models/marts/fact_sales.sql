SELECT
    transaction_id,
    transaction_date,
    sale_date,
    store_id,
    sku,
    channel,
    quantity,
    discount_pct,
    net_revenue_aud
FROM {{ ref('stg_sales') }}
