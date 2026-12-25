-- Databricks for Data Engineers | Section 8.3 Row Filters and Column Masks | Column masks: what each value shows

CREATE FUNCTION prod.governance.mask_email(email STRING)
RETURN CASE
  WHEN is_account_group_member('pii-readers') THEN email
  ELSE concat('***@', split_part(email, '@', 2))
END;

ALTER TABLE prod.silver.customers
ALTER COLUMN email SET MASK prod.governance.mask_email;
