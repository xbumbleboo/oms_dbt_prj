select 
    orderid,
    orderdate,
    customerid,
    employeeid,
    storeid,
    status as StatusCD,
    CASE
        When status = '01' then 'In progress'
        When status = '02' then 'Completed'
        When status = '03' then 'Cancelled'
        else NULL
    end as StatusDesc,
    updated_at
from L1_LANDING.ORDERS