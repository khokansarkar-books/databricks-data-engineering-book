-- Databricks for Data Engineers | Section 9.3 Lakehouse Federation | Federating ShopSphere's live order database

CREATE CONNECTION orders_pg TYPE postgresql
OPTIONS (
  host 'orders-db.shopsphere.internal',
  port '5432',
  user secret('shopsphere', 'pg_user'),
  password secret('shopsphere', 'pg_password')
);

CREATE FOREIGN CATALOG orders_live
USING CONNECTION orders_pg
OPTIONS (database 'orders');

GRANT USE CATALOG, USE SCHEMA, SELECT ON CATALOG orders_live TO `operations`;
