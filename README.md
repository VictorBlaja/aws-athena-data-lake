# AWS Athena Data Lake – Sales Analytics

## Overview
This project demonstrates a simple serverless data engineering workflow using Amazon S3 and Amazon Athena.  
CSV data is stored in S3 and queried directly using Athena external tables (schema-on-read).

## Architecture
![Architecture](architecture/athena_s3_architecture.png)

## Technologies Used
- Amazon S3 (data lake storage)
- Amazon Athena (serverless SQL analytics)
- SQL (DDL and analytical queries)

## Data Flow
1. Raw CSV files are uploaded to an S3 bucket.
2. An Athena external table defines a schema over the S3 data.
3. Analytical SQL queries are executed directly against the data in S3.
4. Query results are written to an S3 results location.

## Key Concepts Demonstrated
- Schema-on-read
- External tables
- Serverless analytics
- Cloud data lake design
- Cost-aware querying (pay-per-scan)

## Example Query
```sql
SELECT
  region,
  COUNT(*) AS orders,
  SUM(amount) AS total_sales
FROM sales
GROUP BY region
ORDER BY total_sales DESC;

Notes

This project uses sample data only.

No AWS credentials or infrastructure identifiers are included.

Designed as a lightweight, reproducible data engineering demo.