-- Databricks for Data Engineers | Section 15.2 Streaming Tables, Materialized Views and Flows | Flows

CREATE OR REFRESH STREAMING TABLE clicks_all;

CREATE FLOW web_clicks   AS INSERT INTO clicks_all BY NAME SELECT * FROM STREAM(web_clicks_raw);
CREATE FLOW app_clicks   AS INSERT INTO clicks_all BY NAME SELECT * FROM STREAM(app_clicks_raw);
