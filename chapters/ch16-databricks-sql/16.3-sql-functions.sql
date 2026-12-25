-- Databricks for Data Engineers | Section 16.3 SQL Scripting, Functions and Procedures | SQL functions

CREATE OR REPLACE FUNCTION dev.gold.revenue_band(revenue DOUBLE)
RETURNS STRING
RETURN CASE WHEN revenue >= 10000 THEN 'high'
            WHEN revenue >= 1000  THEN 'medium'
            ELSE 'low' END;
