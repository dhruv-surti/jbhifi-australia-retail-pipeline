SELECT DISTINCT
    store_id,
    store_name,
    city,
    state
FROM {{ ref('stg_sales') }}
