SELECT
O.ORDERID, O.ORDERDATE, O.CUSTOMERID, O.EMPLOYEEID, O.STOREID,O.StatusCD ,O.StatusDesc, O.UPDATED_AT,
count(distinct O.ORDERID) as ORDER_COUNT,
sum((I.total_sales)) AS REVENUE
from 
{{ ref('orders_stg') }}  O
JOIN 
{{ ref('orderitems_stg') }} I  ON O.ORDERID=I.ORDERID
GROUP BY 
O.ORDERID, O.ORDERDATE, O.CUSTOMERID, O.EMPLOYEEID, O.STOREID, O.StatusCD ,O.StatusDesc, O.UPDATED_AT