# Advanced SQL and Retail Analytics

A worked assignment covering DDL, DML, SELECT, constraints, pagination, CTEs, normalization and window rankings. The final section analyzes a synthetic video rental business.

## Run the exercises

In MySQL 8, create or select an empty practice schema. Run [sample_data.sql](sample_data.sql) first, then [SQL_Assignment (1).sql](SQL_Assignment%20%281%29.sql). The setup includes the Sakila-style tables needed for the final section.

## Check your results

- The pagination example returns product IDs 21 through 30.
- Diana appears in the customer totals with zero orders.
- Store 1 has two distinct titles, of which one has never been rented there. Store 3 has zero titles.
- July 2023 revenue is 16.50. Lina has 11 rentals in the six-month window.

## Files

- [SQL_Assignment (1).sql](SQL_Assignment%20%281%29.sql) contains the worked queries.
- [sample_data.sql](sample_data.sql) creates the small synthetic dataset used in the examples.
