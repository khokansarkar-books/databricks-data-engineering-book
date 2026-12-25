-- Databricks for Data Engineers | Section 8.2 Privileges and Inheritance | Inheritance flows down

-- Analysts can read every gold table, now and in the future
GRANT USE CATALOG ON CATALOG prod TO `analysts`;
GRANT USE SCHEMA, SELECT ON SCHEMA prod.gold TO `analysts`;

-- Engineers build in dev freely
GRANT ALL PRIVILEGES ON CATALOG dev TO `data-engineers`;

-- Only the production service principal writes to prod
GRANT USE CATALOG, USE SCHEMA, SELECT, MODIFY, CREATE TABLE ON CATALOG prod TO `sp-shopsphere-prod`;
