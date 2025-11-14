{{config(materialized = 'table', schema = 'transforming_dev')}}

select
p.productid,
p.productname,
c.categoryname,
s.CompanyName as suppliercompany,
s.ContactName as suppliercontact,
s.city as suppliercity,
s.country as suppliercountry,
p.quantityperunit,
p.unitcost,
p.unitprice,
p.unitsinstock,
p.unitsonorder,
iff(p.unitsinstock > p.unitsonorder, 'ProductAvailable', 'ProductNotAvailable') as ProductAvailability

from
{{ref('stg_products')}} as p
inner join
{{ref('stg_suppliers')}} as s

on p.SupplierID = s.SupplierID

inner join
{{ref('lookup_categories')}} as c

on p.categoryid = c.categoryid