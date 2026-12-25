-- Databricks for Data Engineers | Section 15.3 Expectations: Data Quality Rules

CREATE OR REFRESH STREAMING TABLE orders_valid (
  CONSTRAINT positive_quantity EXPECT (quantity > 0)        ON VIOLATION DROP ROW,
  CONSTRAINT known_status      EXPECT (status IN ('PLACED', 'SHIPPED', 'CANCELLED')),
  CONSTRAINT has_order_id      EXPECT (order_id IS NOT NULL) ON VIOLATION FAIL UPDATE
)
AS SELECT * FROM STREAM(orders_cdc);
