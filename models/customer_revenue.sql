
{{ config(materialized='table') }}

select 
    os.customerid,
    c.customername,
    sum(os.order_count) as total_orders,
    sum(os.revenue) as total_revenue
from {{ ref('orders_fact') }} os
join {{ ref('customer_stg') }} c on os.customerid = c.customerid
group by os.customerid, c.customername