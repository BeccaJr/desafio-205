
    
    

select
    provider_msa_day_sk as unique_field,
    count(*) as n_records

from te_analytics.te_jbecca.fact_provider_msa_day
where provider_msa_day_sk is not null
group by provider_msa_day_sk
having count(*) > 1


