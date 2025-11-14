{{ config(materialized = 'table', schema = 'transforming_dev') }}
 
select
o.OrderID,
od.line_no,
o.customerid,
o.employeeid,
o.shipperid,
od.product_id,
o.freight,
od.unitprice,
od.quantity,
od.discount,
o.orderdate,
round((od.unitprice * od.quantity) * (1-od.discount), 2) as linesalesamount,
round(p.unitcost * od.quantity, 2) as costofgoodssold,
round(((od.unitprice * od.quantity) * (1-od.discount)) - (p.unitcost * od.quantity), 2) as margin
 
from
 
{{ref('stg_orders')}} as o
 
inner join
 
{{ref("stg_orderdetails")}} as od
 
on o.orderid = od.order_id
 
inner join
 
{{ref('stg_products')}} as p
 
on p.productid = od.product_id