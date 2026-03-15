
  create or replace   view te_analytics.te_jbecca.my_second_dbt_model
  
  
  
  
  as (
    -- Use the `ref` function to select from other models

select *
from te_analytics.te_jbecca.my_first_dbt_model
where id = 1
  );

