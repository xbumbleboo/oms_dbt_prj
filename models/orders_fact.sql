{{ config(materialized='table') }}
select 
    o.orderid,
    o.orderdate,
    o.customerid,
    o.employeeid,
    o.storeid,
    o.StatusCD,
    o.StatusDesc,
    o.updated_at,
    count(distinct o.orderid) as order_count,
    sum(oi.totalprice) as revenue
from {{ ref('order_stg') }} o
join {{ ref('orderitems_stg') }} oi on o.orderid = oi.orderid
group by
    o.orderid,
    o.orderdate,
    o.customerid,
    o.employeeid,
    o.storeid,
    o.StatusCD,
    o.StatusDesc,
    o.updated_at