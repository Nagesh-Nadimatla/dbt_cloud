SELECT 
ORDERITEMID, ORDERID, PRODUCTID, QUANTITY, UNITPRICE, 
QUANTITY * UNITPRICE as total_sales ,
UPDATED_AT 
FROM 
{{ source('landing','orderitems') }}