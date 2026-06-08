/* * SCRIPT: users Expiry Management
 * Purpose: Identify and update the status of utility records that have passed their expiry date
 */

-- 1. IDENTIFICATION: Retrieve all currently active users with an expiry date earlier than today.
-- This step serves as a pre-check to preview the records affected before performing any modifications.

SELECT * FROM users 
WHERE expiry_date < CURRENT_DATE 
  AND status = 'ACTIVE';

-- 2. UPDATE: Change the status to 'EXPIRED' and record the modification time.
-- The WHERE clause mirrors the identification step to ensure consistency and precision, 
-- targeting only the verified set of outdated records.

UPDATE users 
SET status = 'EXPIRED',
    updated_at = CURRENT_TIMESTAMP
WHERE expiry_date < CURRENT_DATE 
  AND status = 'ACTIVE';

-- 3. FINAL VERIFICATION: Count the total number of expired users in the system.
-- This provides a final confirmation to ensure that the update operation resulted in the expected 
-- total count of expired records.

SELECT COUNT(*) AS total_expired_users 
FROM users 
WHERE status = 'EXPIRED';