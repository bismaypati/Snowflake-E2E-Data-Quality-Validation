# Snowflake End-to-End Data Quality & Validation Project

An end-to-end Snowflake learning and QA validation portfolio covering SQL fundamentals, data engineering, ingestion, ETL, CDC, access control, Snowpipe, Streams, Tasks, Time Travel, and source-to-target validation.

## Repository structure

The `sql/` directory preserves the original project SQL files and learning folders. Scripts include practical exercises and end-to-end workflows for loading, transforming, reconciling, and validating data in Snowflake.

## Key areas

- SQL fundamentals and advanced views
- Data engineering and role-based access control (RBAC)
- Internal and external stages, file formats, and S3 storage integrations
- ETL transformations and CDC/MERGE workflows
- Snowpipe auto-ingestion and scheduled Tasks
- Streams, Time Travel, cloning, stored procedures, and UDFs
- End-to-end QA checks and source-to-target reconciliation

## Before running the scripts

1. Review each script and execute statements in the intended order for your Snowflake account.
2. Replace placeholders such as `<YOUR_AWS_ACCOUNT_ID>`, `<YOUR_IAM_ROLE_NAME>`, `<YOUR_S3_BUCKET_NAME>`, and `<REPLACE_WITH_A_UNIQUE_PASSWORD>` with values from your own environment.
3. Configure AWS IAM trust and permissions and Snowflake storage integrations for your own account. Do not commit credentials, passwords, private keys, or tokens.
4. Some scripts are historical practice exercises and may depend on objects created by earlier statements or on account-specific configuration.

## Security note

This repository intentionally uses placeholders for account-specific AWS identifiers, bucket names, and passwords. Never put active AWS keys or Snowflake credentials in source control. If credentials were previously committed or shared, revoke or rotate them at the provider.

## Scope

This is a hands-on portfolio project and practice repository. Run and adapt the SQL in a non-production environment; review privileges and resource usage before execution.
