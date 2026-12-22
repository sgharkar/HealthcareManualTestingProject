-- Healthcare application sample database queries
-- Assumed tables: members, policies, claims, providers, claim_payments
-- Adjust table/column names to match your actual schema.

-- 1. View all claims for a member
SELECT claim_id, member_id, claim_date, claim_amount, claim_status
FROM claims
WHERE member_id = 10001
ORDER BY claim_date DESC;

-- 2. Find duplicate claim submissions (possible duplicate business records)
SELECT member_id, provider_id, claim_date, claim_amount, COUNT(*) AS duplicate_count
FROM claims
GROUP BY member_id, provider_id, claim_date, claim_amount
HAVING COUNT(*) > 1;

-- 3. Claims by status
SELECT claim_status, COUNT(*) AS total_claims
FROM claims
GROUP BY claim_status
ORDER BY total_claims DESC;

-- 4. Total claim amount by member
SELECT member_id, SUM(claim_amount) AS total_claim_amount
FROM claims
GROUP BY member_id;

-- 5. Claims submitted outside policy coverage dates
SELECT c.claim_id, c.member_id, c.claim_date, p.policy_id,
       p.coverage_start_date, p.coverage_end_date
FROM claims c
JOIN policies p ON p.member_id = c.member_id
WHERE c.claim_date < p.coverage_start_date
   OR c.claim_date > p.coverage_end_date;

-- 6. Claims with missing or invalid member reference
SELECT c.claim_id, c.member_id
FROM claims c
LEFT JOIN members m ON m.member_id = c.member_id
WHERE m.member_id IS NULL;

-- 7. Approved claims without a payment record
SELECT c.claim_id, c.member_id, c.claim_amount
FROM claims c
LEFT JOIN claim_payments cp ON cp.claim_id = c.claim_id
WHERE c.claim_status = 'APPROVED'
  AND cp.claim_id IS NULL;

-- 8. Compare approved claim amount with total payment
SELECT c.claim_id, c.claim_amount,
       COALESCE(SUM(cp.paid_amount), 0) AS total_paid
FROM claims c
LEFT JOIN claim_payments cp ON cp.claim_id = c.claim_id
WHERE c.claim_status = 'APPROVED'
GROUP BY c.claim_id, c.claim_amount
HAVING COALESCE(SUM(cp.paid_amount), 0) <> c.claim_amount;

-- 9. Claims by provider
SELECT pr.provider_id, pr.provider_name, COUNT(c.claim_id) AS claim_count,
       SUM(c.claim_amount) AS total_claim_amount
FROM providers pr
LEFT JOIN claims c ON c.provider_id = pr.provider_id
GROUP BY pr.provider_id, pr.provider_name
ORDER BY claim_count DESC;

-- 10. Members with no claims
SELECT m.member_id, m.first_name, m.last_name
FROM members m
LEFT JOIN claims c ON c.member_id = m.member_id
WHERE c.claim_id IS NULL;

-- 11. Claims created in a date range (portable date literals)
SELECT claim_id, member_id, claim_date, claim_amount
FROM claims
WHERE claim_date >= DATE '2026-01-01'
  AND claim_date <  DATE '2027-01-01';

-- 12. Validate claim amount is positive
SELECT claim_id, claim_amount
FROM claims
WHERE claim_amount IS NULL OR claim_amount <= 0;

-- 13. Member policy count
SELECT member_id, COUNT(*) AS policy_count
FROM policies
GROUP BY member_id;

-- 14. Claims with member and provider details
SELECT c.claim_id, m.first_name, m.last_name, pr.provider_name,
       c.claim_date, c.claim_amount, c.claim_status
FROM claims c
JOIN members m ON m.member_id = c.member_id
JOIN providers pr ON pr.provider_id = c.provider_id;

-- 15. Reconciliation: submitted claims vs status totals
SELECT COUNT(*) AS total_claims,
       SUM(CASE WHEN claim_status = 'APPROVED' THEN 1 ELSE 0 END) AS approved,
       SUM(CASE WHEN claim_status = 'REJECTED' THEN 1 ELSE 0 END) AS rejected,
       SUM(CASE WHEN claim_status = 'PENDING' THEN 1 ELSE 0 END) AS pending
FROM claims;
