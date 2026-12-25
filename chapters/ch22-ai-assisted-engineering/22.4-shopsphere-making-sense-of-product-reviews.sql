-- Databricks for Data Engineers | Section 22.4 AI Functions in Pipelines | ShopSphere: making sense of product reviews

CREATE OR REPLACE MATERIALIZED VIEW silver.review_insights AS
SELECT
  review_id,
  product_id,
  review_text,
  ai_analyze_sentiment(review_text) AS sentiment,
  ai_classify(review_text, ARRAY('quality', 'delivery', 'price', 'packaging', 'other')) AS topic
FROM bronze.product_reviews;
