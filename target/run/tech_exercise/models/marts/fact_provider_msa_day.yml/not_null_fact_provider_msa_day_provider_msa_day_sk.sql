
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select provider_msa_day_sk
from te_analytics.te_jbecca.fact_provider_msa_day
where provider_msa_day_sk is null



  
  
      
    ) dbt_internal_test