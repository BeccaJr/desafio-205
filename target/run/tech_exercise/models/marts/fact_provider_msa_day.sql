
  
    

create or replace transient table te_analytics.te_jbecca.fact_provider_msa_day
    
    
    
    as (

SELECT
    md5(cast(coalesce(cast(m.msa as TEXT), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(s.provider as TEXT), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(DATE(s.extracted_at) as TEXT), '_dbt_utils_surrogate_key_null_') as TEXT)) AS provider_msa_day_sk
    , m.msa
    , s.provider
    , DATE(s.extracted_at) AS date
    , COUNT(DISTINCT s.decoded_id) AS count_scooters
FROM
    te_analytics.te_jbecca.temp_dedup_scooter_location s
INNER JOIN
    te_analytics.te_jbecca.stg_us_hex7_msa m
ON
    s.hex_7 = m.hex_7
GROUP BY
    1, 2, 3, 4
    )
;


  