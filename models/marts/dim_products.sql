SELECT DISTINCT
    sku,
    product_name,
    category,
    brand,
    unit_price AS list_price_aud
FROM {{ ref('stg_sales') }}
