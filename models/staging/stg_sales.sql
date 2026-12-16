SELECT
    transaction_id,
    transaction_date,
    DATE(transaction_date) AS sale_date,
    store_id,
    TRIM(store_name) AS store_name,
    UPPER(TRIM(state)) AS state,
    TRIM(city) AS city,
    sku,
    TRIM(product_name) AS product_name,
    TRIM(category) AS category,
    TRIM(brand) AS brand,
    channel,
    quantity,
    unit_price,
    discount_pct,
    ROUND(quantity * unit_price * (1 - discount_pct / 100.0), 2) AS net_revenue_aud
FROM {{ source('jbhifi_raw', 'jbhifi_sales_raw') }}
WHERE transaction_id IS NOT NULL
