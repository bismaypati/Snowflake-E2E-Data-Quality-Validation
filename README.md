# Snowflake End-to-End Data Engineering & Quality Validation

A hands-on Snowflake portfolio project demonstrating end-to-end data ingestion, ETL transformations, incremental data processing, access control, and data quality validation.

The project combines Snowflake SQL development with QA validation practices to demonstrate how data can be loaded, transformed, reconciled, and verified across different processing layers.

---

## Project Overview

This repository contains practical SQL implementations covering Snowflake fundamentals, data engineering concepts, cloud storage integration, and end-to-end data validation.

The project focuses on two important areas:

- **Data Engineering:** Building and understanding data ingestion, transformation, CDC, Streams, Tasks, and Snowflake object management.
- **Data Quality Engineering:** Validating source-to-target data, checking duplicates and invalid records, reconciling record counts, and verifying incremental changes.

The scripts are organized into learning and implementation folders while preserving the original SQL exercises and project work.

## End-to-End Data Flow

The core validation workflow follows a layered data processing approach:

```text
        Source Data (CSV)
               |
               v
       Snowflake Ingestion
               |
               v
          RAW Layer
               |
               v
        STAGING Layer
               |
               v
       Transformation
               |
               v
         TARGET Layer
               |
               v
       QA VALIDATION
               |
       +-------+--------+
       |       |        |
   Row Count  Duplicates  Data Rules
   Checks     Checks      Validation
       |       |        |
       +-------+--------+
               |
               v
      Source-to-Target
        Reconciliation
```

Additional workflows cover incremental processing using CDC and MERGE, automated ingestion using Snowpipe, and scheduled processing using Tasks.

## Repository Structure

```text
Snowflake-E2E-Data-Quality-Validation/
│
├── README.md
│
└── sql/
    │
    ├── 1_SQL_Fundamentals/
    │   ├── 1_Employee_Table_Practice.sql
    │   └── 8_Table_Types_Dynamic_and_Iceberg.sql
    │
    ├── 2_SQL_Advanced_Views/
    │   └── 10_sql_advanced_views.sql
    │
    ├── 4_Data_Engineering/
    │   ├── 2_RBAC_Roles_Privielage.sql
    │   ├── 6_Time_Travel_Data_Recovery.sql
    │   └── 7_Store_Procedures_UDFs.sql
    │
    ├── 5_ETL_Pipelines/
    │   ├── 3_Internal_External_Stages.sql
    │   ├── 4_CDC_and_Merge.sql
    │   ├── 5_ETL_Transformation.sql
    │   └── 9_Streams_and_Tasks.sql
    │
    ├── 06_Snowpipe_and_AWS_S3_Auto_Ingestion/
    │   ├── 01_Snowflake_Account_Verification.sql
    │   ├── 02_AWS_S3_Storage_Integration.sql
    │   ├── 03_External_Stage_and_File_Format.sql
    │   ├── 04_Snowpipe_Auto_Ingest.sql
    │   └── 05_Scheduled_Task_and_Validation.sql
    │
    ├── 07_Advanced_Snowflake_Concepts/
    │   ├── 01_Time_Travel_Fail_Safe_and_Cloning.sql
    │   └── 02_Streams_and_CDC.sql
    │
    └── 6_End_to_End_QA_Projects/
        └── 01_Project_Setup_and_Source_Data.sql
```

**Project inventory:** 18 SQL scripts organized across 7 topic folders.

## Technical Coverage

### 1. SQL Fundamentals and Advanced SQL
- Table creation and data manipulation
- Filtering, sorting, aggregation, and grouping
- Joins and data comparisons
- Advanced views and table types

### 2. Snowflake Data Engineering
- Snowflake databases, schemas, tables, and warehouses
- Internal and external stages
- File formats and data loading
- Stored procedures and user-defined functions
- Role-based access control (RBAC)

### 3. ETL and Incremental Data Processing
- Raw-to-staging and staging-to-target workflows
- Data transformation and validation
- CDC implementation
- MERGE-based insert and update processing
- Streams and Tasks

### 4. AWS S3 and Snowpipe Integration
- AWS S3 external storage integration
- Snowflake storage integration
- External stages
- Snowpipe auto-ingestion
- Scheduled processing and validation

### 5. Advanced Snowflake Concepts
- Time Travel and data recovery
- Fail-safe concepts
- Zero-copy cloning
- Materialized and secure views
- Streams, Tasks, and advanced processing

## Data Quality and QA Validation

The project includes practical validation scenarios such as:

| Validation Area | Checks Performed |
|---|---|
| Record count | Source-to-target count reconciliation |
| Duplicate validation | Duplicate business key identification |
| NULL validation | Required-field checks |
| Business rules | Invalid business record identification |
| Transformation | Source and target field comparison |
| CDC validation | Insert and update verification |
| Incremental processing | Validation of changed records |
| Access control | Role and privilege verification |

The end-to-end employee data validation exercise recorded:

- Source records: 10
- Target records: 10
- Duplicate employee IDs: 0
- Invalid business records: 0

## CDC and Incremental Processing

The project demonstrates incremental data processing using CDC and MERGE operations.

Example scenarios include:

- Updating existing employee records.
- Inserting new employee records.
- Detecting changed records.
- Avoiding unnecessary updates when values have not changed.
- Verifying inserted and updated record counts.
- Maintaining batch-level audit information.

## Setup and Execution

1. Create or access a Snowflake account.
2. Open a Snowflake SQL worksheet.
3. Review the relevant SQL script before execution.
4. Create the required database, schema, warehouse, and supporting objects.
5. Execute statements in the intended order.
6. Verify the results using the validation queries.

Some scripts depend on objects created in earlier scripts. AWS S3 and Snowpipe exercises additionally require AWS IAM permissions, storage integration configuration, and event notification setup.

## Configuration and Security

Account-specific values have been replaced with placeholders.

Before execution, configure your own environment values, including:

- AWS account ID
- IAM role name
- S3 bucket name
- Snowflake user credentials

Never commit active passwords, AWS access keys, secret keys, tokens, or private keys to source control.

Run the scripts in a non-production environment and review access privileges and warehouse usage before execution.

## Project Objective

The objective of this project is to demonstrate practical understanding of Snowflake data engineering and QA validation workflows, including how data moves through ingestion and transformation layers and how its accuracy and completeness can be verified.

**Focus:** Snowflake SQL | Data Engineering | ETL | CDC | AWS S3 | Snowpipe | Data Quality | Source-to-Target Validation
