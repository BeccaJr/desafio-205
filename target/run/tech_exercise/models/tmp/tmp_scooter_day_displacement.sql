
  create or replace   view te_analytics.te_jbecca.tmp_scooter_day_displacement
  
  
  
  
  as (
    

SELECT
    decoded_id
    , provider
    , msa
    , date
    , ST_DISTANCE(
        ST_MAKEPOINT(start_lng, start_lat)
        , ST_MAKEPOINT(end_lng, end_lat)
    ) AS displacement
FROM
    te_analytics.te_jbecca.tmp_scooter_day_first_last
  );

