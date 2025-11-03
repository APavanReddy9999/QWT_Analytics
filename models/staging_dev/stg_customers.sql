{{ config (materialiazed ='table') }}

select * 
FROM {{ source("qwt_raw","raw_customers") }}