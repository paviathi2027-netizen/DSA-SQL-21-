SELECT 
COALESCE(a.user_id, p.user_id) as user_id,
CASE
   WHEN a.status = 'CHURN' AND p.paid IS NOT NULL THEN 'RESURRECT'
     
  WHEN a.status IN ('EXISTING','RESURRECT','NEW') AND p.paid IS NOT NULL THEN 'EXISTING'
     
  WHEN a.status IS NULL AND p.paid IS NOT NULL THEN 'NEW'   
     
  WHEN p.paid IS NULL THEN 'CHURN'
  END AS new_status
FROM advertiser  a 
LEFT JOIN daily_pay p
ON a.user_id = p.user_id

UNION

SELECT 
COALESCE(a.user_id, p.user_id) as user_id,
CASE
   WHEN a.status = 'CHURN' AND p.paid IS NOT NULL THEN 'RESURRECT'
     
  WHEN a.status IN ('EXISTING','RESURRECT','NEW') AND p.paid IS NOT NULL THEN 'EXISTING'
     
  WHEN a.status IS NULL AND p.paid IS NOT NULL THEN 'NEW'   
     
  WHEN p.paid IS NULL THEN 'CHURN'
  END AS new_status
FROM advertiser  a 
RIGHT JOIN daily_pay p
ON a.user_id = p.user_id
WHERE a.user_id is NULL
ORDER BY user_id;




