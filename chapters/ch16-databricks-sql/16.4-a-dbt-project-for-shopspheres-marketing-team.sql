-- Databricks for Data Engineers | Section 16.4 dbt on Databricks | A dbt project for ShopSphere's marketing team

-- models/marts/campaign_performance.sql
{{ config(
    materialized = 'incremental',
    incremental_strategy = 'merge',
    unique_key = ['order_date', 'region']
) }}

SELECT order_date, customer_region AS region,
       count(*) AS orders, sum(revenue) AS revenue
FROM {{ source('gold', 'fact_sales') }}
{% if is_incremental() %}
WHERE order_date >= (SELECT max(order_date) - INTERVAL 3 DAYS FROM {{ this }})
{% endif %}
GROUP BY ALL
