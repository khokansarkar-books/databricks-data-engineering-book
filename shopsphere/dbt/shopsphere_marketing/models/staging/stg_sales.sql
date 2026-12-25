-- models/staging/stg_sales.sql: the sales columns marketing uses
SELECT order_id, order_date, customer_id, customer_region, store_id,
       product_id, quantity, revenue, status
FROM {{ source('gold', 'fact_sales') }}
WHERE status <> 'CANCELLED'
