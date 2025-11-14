{{ config(materialized = 'view', schema = 'reporting_dev')}}
 
{% set v_linenumbers = get_line_numbers() %}
 
select
orderid,
 
{% for line_no in v_linenumbers %}
sum(case when line_no = {{line_no}} then linesalesamount end) as line_no{{line_no}}_sales,
{% endfor %}
 
 
sum(linesalesamount) as total_sales
 
from {{ref('fct_orders')}}
 
group by 1