{{
    config(
        materialized='incremental',
        unique_key='OrderID'
    )
}}

select
OrderID,
OrderDate,
CustomerID,
EmployeeID,
ShipperID,
Freight
FROM {{ source("qwt_raw","raw_orders") }}

{% if is_incremental() %}

  WHERE OrderDate > (SELECT MAX(OrderDate) FROM {{ this }})

{% endif %}