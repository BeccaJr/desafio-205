
  create or replace   view te_analytics.te_jbecca.tmp_dedup_scooter_locations
  
  
  
  
  as (
    

WITH ranked AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY decoded_id, extracted_at
            ORDER BY extracted_at DESC
        ) AS rank
    FROM te_analytics.te_jbecca.stg_scooter_locations
)
SELECT
    *
FROM 
    ranked
WHERE 
    rank = 1
  );

