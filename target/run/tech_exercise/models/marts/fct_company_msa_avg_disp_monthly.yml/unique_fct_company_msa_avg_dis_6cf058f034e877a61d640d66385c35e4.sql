
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    company_msa_avg_disp_monthly_sk as unique_field,
    count(*) as n_records

from te_analytics.te_jbecca.fct_company_msa_avg_disp_monthly
where company_msa_avg_disp_monthly_sk is not null
group by company_msa_avg_disp_monthly_sk
having count(*) > 1



  
  
      
    ) dbt_internal_test