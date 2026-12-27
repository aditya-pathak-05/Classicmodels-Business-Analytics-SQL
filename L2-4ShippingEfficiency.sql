/*
Shipping Efficiency by Country: 
What is the average number of days it takes to ship an order 
for each customer country? 
Which countries experience the slowest fulfillment?
*/

WITH DIFF AS(
    SELECT 
        O.CUSTOMERNUMBER AS `CUSTOMER NUMBER`,
        DATEDIFF(O.SHIPPEDDATE, O.ORDERDATE) AS `SHIPPED IN`
    FROM 
        ORDERS AS O
    WHERE
        O.status <> 'Cancelled' AND
        O.SHIPPEDDATE IS NOT NULL
) 
SELECT
    C.country AS `COUNTRY NAME`,
    COUNT(DISTINCT C.customerNumber) AS `TOTAL CUSTOMERS`,
    AVG(DIFF.`SHIPPED IN`) AS `AVG NO. OF DAYS FOR SHIPPING` 
FROM 
    customers AS C
INNER JOIN
    DIFF ON C.customerNumber = DIFF.`CUSTOMER NUMBER`
GROUP BY
    COUNTRY
ORDER BY
    `AVG NO. OF DAYS FOR SHIPPING` DESC;