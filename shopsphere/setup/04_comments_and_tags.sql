-- Section 7.4: comment and tag the gold tables (capstone milestone M4).
COMMENT ON TABLE prod.gold.fact_sales IS 'One row per order. Revenue = quantity x unit price, cancelled orders included; filter on status for net revenue.';
COMMENT ON TABLE prod.gold.daily_sales IS 'Orders, revenue and cancellations per day and store city.';
COMMENT ON TABLE prod.gold.dim_customer IS 'Customer versions (SCD Type 2) with valid_from and valid_to.';
ALTER TABLE prod.gold.fact_sales SET TAGS ('domain' = 'sales', 'owner' = 'data-engineering');
ALTER TABLE prod.gold.daily_sales SET TAGS ('domain' = 'sales', 'owner' = 'data-engineering');
