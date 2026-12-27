/*
Operational Bottlenecks: List all orders that were not shipped 
on time (shippedDate > requiredDate) 
or are currently 'On Hold' or 'Disputed'. 
Include the order comments so management can see why.
*/


select 
    ORDERNUMBER AS `ORDER ID`,
    ORDERDATE AS `ORDER DATE`,
    REQUIREDDATE AS `REQUIRED DATE`,
    SHIPPEDDATE AS `SHIPPED DATE`,
    COMMENTS AS COMMENTS
FROM 
    orders
WHERE   
    SHIPPEDDATE > REQUIREDDATE
ORDER BY
    `ORDER ID`;
