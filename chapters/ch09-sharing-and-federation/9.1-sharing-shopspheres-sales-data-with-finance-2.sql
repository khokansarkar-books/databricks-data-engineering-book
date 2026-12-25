-- Databricks for Data Engineers | Section 9.1 Delta Sharing | Sharing ShopSphere's sales data with finance

CREATE CATALOG shopsphere_sales USING SHARE shopsphere.finance_sales;
GRANT USE CATALOG, USE SCHEMA, SELECT ON CATALOG shopsphere_sales TO `finance-analysts`;
