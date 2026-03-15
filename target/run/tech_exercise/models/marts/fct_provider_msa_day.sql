
  
    

create or replace transient table te_analytics.te_jbecca.fct_provider_msa_day
    
    
    
    as (

WITH
scooters_locations AS (
    SELECT
        provider
        , decoded_id
        , hex_7
        , DATE(extracted_at) AS date
    FROM
        te_analytics.te_jbecca.tmp_dedup_scooter_locations
)
, msa_mapping AS (
    SELECT
        hex_7
        , msa
    FROM
        te_analytics.te_jbecca.stg_us_hex7_msa
)
, scooter_msa AS (
    SELECT
        sl.provider
        , sl.decoded_id
        , sl.date
        , mm.msa
    FROM
        scooters_locations sl
    INNER JOIN
        msa_mapping mm
    ON
        sl.hex_7 = mm.hex_7
)
, grouping AS (
    SELECT
        provider
        , msa
        , date
        , COUNT(DISTINCT decoded_id) AS count_scooters
    FROM
        scooter_msa
    GROUP BY
        provider
        , msa
        , date
)
, final AS (
    SELECT
        md5(cast(coalesce(cast(msa as TEXT), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(provider as TEXT), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(date as TEXT), '_dbt_utils_surrogate_key_null_') as TEXT)) AS provider_msa_day_sk
        , msa
        , provider
        , date
        , count_scooters
    FROM
        grouping
)
SELECT
    *
FROM
    final
    )
;


  