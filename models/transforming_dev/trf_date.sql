{{config(materialized = 'table', schema = 'transforming_dev')}}

{% set min_orderdate = get_min_orderdate() %}

{% set max_order_date = get_max_orderdate() %}

{{ dbt_date.get_date_dimension(min_orderdate, max_order_date) }}