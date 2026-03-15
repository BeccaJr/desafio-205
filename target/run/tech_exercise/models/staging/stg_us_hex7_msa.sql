
  create or replace   view te_analytics.te_jbecca.stg_us_hex7_msa
  
  
  
  
  as (
    

SELECT
    HEX7 AS hex_7
    , HEX7_CENTROID AS hex_7_centroid
    , MSA AS msa
FROM TE_RAW.SCOOTERS.US_HEX7_MSA
  );

