This project provides a robust SQL solution to manage the lifecycle of utility records by identifying and updating their status based on expiry dates.

Overview
In any system managing subscriptions or utilities, it is crucial to handle expired records efficiently to ensure data accuracy and compliance. This script automates the transition of utility records from an 'ACTIVE' state to an 'EXPIRED' state once their validity period has passed.

Database Structure
The logic operates on a table named utilities with the following key columns:

id: Unique identifier for the utility record.

expiry_date: The date when the utility validity ends.

status: The current state of the utility (e.g., 'ACTIVE', 'EXPIRED').

updated_at: A timestamp recording the last modification.

How it works
The SQL script performs the update in three controlled steps:

Identification: Runs a SELECT query to preview records that meet the expiry criteria.

Execution: Updates the status of these records to 'EXPIRED' and refreshes the updated_at timestamp.

Verification: Performs a count of all 'EXPIRED' records to confirm the operation was successful.

Usage
You can execute these queries sequentially in your preferred SQL management tool (e.g., MySQL, PostgreSQL, SQL Server).

SQL
/* 1. Identification */
SELECT * FROM utilities 
WHERE expiry_date < CURRENT_DATE 
  AND status = 'ACTIVE';

/* 2. Update */
UPDATE utilities 
SET status = 'EXPIRED',
    updated_at = CURRENT_TIMESTAMP
WHERE expiry_date < CURRENT_DATE 
  AND status = 'ACTIVE';

/* 3. Final Verification */
SELECT COUNT(*) AS total_expired_utilities 
FROM utilities 
WHERE status = 'EXPIRED';
Best Practices implemented
Pre-verification: Always identify the target records before running an UPDATE to prevent accidental data loss.

Auditability: Updating the updated_at column ensures we maintain a trace of when the record status was changed.

Code Readability: Using descriptive, standardized English naming conventions for tables and columns.