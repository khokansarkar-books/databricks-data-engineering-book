-- Databricks for Data Engineers | Section 5.3 Creating and Writing Tables | Define the schema up front for silver and gold

CREATE TABLE IF NOT EXISTS dev.silver.orders (
  order_id     BIGINT    NOT NULL COMMENT 'Unique order number from the order system',
  customer_id  STRING,
  store_id     STRING,
  product_id   STRING,
  quantity     INT,
  unit_price   DOUBLE,
  status       STRING    COMMENT 'PLACED, SHIPPED or CANCELLED',
  order_ts     TIMESTAMP COMMENT 'When the order was first placed',
  updated_at   TIMESTAMP COMMENT 'Time of the latest change applied',
  CONSTRAINT positive_quantity CHECK (quantity > 0)
)
CLUSTER BY AUTO
COMMENT 'Current state of every ShopSphere order';
