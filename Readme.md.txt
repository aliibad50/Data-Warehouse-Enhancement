# Method SWAG Data Warehouse Enhancement Project

This project outlines the schema modifications, new data structures, and analytical queries to support advanced analytics for the Method SWAG e-commerce application.

## Overview

The goal is to address several use cases:
1.  Customer segmentation based on Browse behavior.
2.  Integration of a Loyalty Program.
3.  Identification of high-value customer segments and churn analysis.
4.  Enhanced demographic segmentation.
5.  Product affinity segmentation.

## Folder Structure

* `/sql`: Contains SQL scripts for schema changes (DDL) and analytical queries (DML).
* `/docs`: Contains documentation like data dictionary updates.
* `requirements_conceptual.txt`: Lists conceptual data sources and technologies.

## Implementation Notes

* The SQL scripts provided are for schema definition and analytical examples.
* ETL processes need to be developed separately to populate these new and modified structures.
* Ensure foreign key constraints, appropriate data types, and indexing for performance in your target database system.
* Consider SCD Type 2 implementation for `Dim_Loyalty_Member.Tier_Level` and `Dim_Loyalty_Member.Points_Balance` if historical tracking is critical. The provided DDL is a basic version.