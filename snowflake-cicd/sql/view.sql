create or replace view EDW_DEV.CURATED.REGION_INFO_V as select *,current_timestamp() as last_loaded_date from  EDW_DEV.CURATED.REGION_INFO_V1
 order by 1