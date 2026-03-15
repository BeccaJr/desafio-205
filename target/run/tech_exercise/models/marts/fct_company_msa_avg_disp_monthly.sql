
  
    

create or replace transient table te_analytics.te_jbecca.fct_company_msa_avg_disp_monthly
    
    
    
    as (

SELECT
    md5(cast(coalesce(cast(msa as TEXT), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(provider as TEXT), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(DATE_TRUNC('month', date) as TEXT), '_dbt_utils_surrogate_key_null_') as TEXT)) AS company_msa_month_sk
    , msa
    , provider
    , DATE_TRUNC('month', date) AS month
    , AVG(displacement) AS average_displacement
FROM
    te_analytics.te_jbecca.tmp_scooter_day_displacement
GROUP BY
    1, 2, 3, 4
    )
;


  