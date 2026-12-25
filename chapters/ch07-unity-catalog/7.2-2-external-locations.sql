-- Databricks for Data Engineers | Section 7.2 Reaching Cloud Storage | 2. External locations

CREATE EXTERNAL LOCATION crm_landing
URL 's3://shopsphere-crm-exports/'
WITH (STORAGE CREDENTIAL shopsphere_s3_role)
COMMENT 'Daily CRM exports dropped by the CRM vendor';

GRANT READ FILES ON EXTERNAL LOCATION crm_landing TO `data-engineers`;
