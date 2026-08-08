-- Warehouse definitions
DEFINE WAREHOUSE ASSA_DB.DCM_SCHEMA.ASSA_WH{{env_suffix}}
WITH
  WAREHOUSE_SIZE = '{{wh_size}}'
  AUTO_SUSPEND = 60
  AUTO_RESUME = TRUE
  INITIALLY_SUSPENDED = TRUE
  COMMENT = 'Main warehouse for ASSA project';
