-- Section 8.2: least-privilege grants. Create these account groups first:
-- analysts, data-engineers, shopsphere-admins, pii-readers,
-- store-managers-west, -north, -south, -east; and the service principal
-- sp-shopsphere-prod. Run as a metastore or catalog admin.

-- Analysts can read every gold table, now and in the future
GRANT USE CATALOG ON CATALOG prod TO `analysts`;
GRANT USE SCHEMA, SELECT ON SCHEMA prod.gold TO `analysts`;

-- Engineers build in dev freely
GRANT ALL PRIVILEGES ON CATALOG dev TO `data-engineers`;

-- Only the production service principal writes to prod
GRANT USE CATALOG, USE SCHEMA, SELECT, MODIFY, CREATE TABLE ON CATALOG prod TO `sp-shopsphere-prod`;

-- Store managers read gold through the row filter below
GRANT USE CATALOG ON CATALOG prod TO `store-managers-west`, `store-managers-north`,
                                     `store-managers-south`, `store-managers-east`;
GRANT USE SCHEMA, SELECT ON SCHEMA prod.gold TO `store-managers-west`, `store-managers-north`,
                                               `store-managers-south`, `store-managers-east`;
