-- Databricks for Data Engineers | Section 11.2 Your First Auto Loader Stream

CREATE VOLUME IF NOT EXISTS dev.raw.checkpoints COMMENT 'Streaming checkpoints';
DROP TABLE IF EXISTS dev.bronze.clicks;
