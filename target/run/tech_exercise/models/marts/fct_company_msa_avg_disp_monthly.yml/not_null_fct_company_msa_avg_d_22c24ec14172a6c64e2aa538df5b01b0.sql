
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select company_msa_avg_disp_monthly_sk
from te_analytics.te_jbecca.fct_company_msa_avg_disp_monthly
where company_msa_avg_disp_monthly_sk is null



  
  
      
    ) dbt_internal_test