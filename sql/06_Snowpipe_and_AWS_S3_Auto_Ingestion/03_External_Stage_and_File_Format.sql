--create the external stage in Snowflake

CREATE STAGE E2E_S3_EXT_STAGE
  URL = 's3://<YOUR_S3_BUCKET_NAME>/'
  STORAGE_INTEGRATION = E2E_S3_STORAGE_INT;

--test Snowflake-to-S3 access
LIST @E2E_QA_PROJECT_DB.RAW.E2E_S3_EXT_STAGE;

SELECT SYSTEM$VALIDATE_STORAGE_INTEGRATION(
    'E2E_S3_STORAGE_INT',
    's3://<YOUR_S3_BUCKET_NAME>/',
    'validation_test.txt',
    'list'
);

DESC INTEGRATION E2E_S3_STORAGE_INT;



-- =====================================================
-- Use the storage-integration stage; do not embed IAM user keys in SQL.
LIST @E2E_S3_EXT_STAGE;

--Next: Create the CSV file format
CREATE OR REPLACE FILE FORMAT E2E_EMPLOYEE_CSV_FORMAT
    TYPE = CSV
    SKIP_HEADER = 1
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    NULL_IF = ('NULL', 'null', '');

--Verify the S3 file
LIST @E2E_S3_EXT_STAGE;
