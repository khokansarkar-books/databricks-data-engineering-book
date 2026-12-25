-- Databricks for Data Engineers | Section 5.6 Time Travel, History and Restore | Undo a mistake

RESTORE TABLE dev.silver.orders TO VERSION AS OF 3;
