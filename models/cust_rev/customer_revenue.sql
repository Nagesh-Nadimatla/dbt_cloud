select c.customerid,c.CUSTMER_NAME,
sum(o.ORDER_COUNT) as orders_Count,
sum(o.REVENUE) as REVENUE 
from {{ ref('customers_stg') }} c join 
{{ ref('orders_fact') }} o on o.customerid =c.customerid
group by 1,2