-- Databricks for Data Engineers | Section 4.6 Spark 4 Features Worth Knowing | 2. The VARIANT type for semi-structured data

CREATE TABLE dev.bronze.click_events AS
SELECT parse_json(raw_json) AS payload
FROM dev.bronze.click_events_text;

SELECT payload:event_type::string AS event_type,
       payload:device::string     AS device
FROM dev.bronze.click_events;
