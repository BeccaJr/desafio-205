
  create or replace   view te_analytics.te_jbecca.temp_dedup_scooter_location
  
  
  
  
  as (
    

WITH ranked AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY decoded_id, extracted_at
            ORDER BY extracted_at
        ) AS rank
    FROM te_analytics.te_jbecca.stg_scooter_location
)
SELECT
    *
FROM 
    ranked
WHERE 
    rank = 1
  );

