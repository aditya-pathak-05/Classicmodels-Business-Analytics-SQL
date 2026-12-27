/*
easonality & Monthly Growth:
Calculate total monthly revenue across all years 
(2003, 2004, 2005).
Which month consistently sees the highest spike in orders?
*/

SELECT 
    EXTRACT(YEAR FROM O.ORDERDATE) AS `YEAR`,
    EXTRACT(MONTH FROM O.ORDERDATE) AS `MONTH`,
    COUNT(DISTINCT O.ORDERNUMBER) AS `TOTAL ORDERS`,
    SUM(OD.QUANTITYORDERED * OD.PRICEEACH) AS `MONTHLY REVENUE`
FROM
    ORDERS AS O
INNER JOIN
    orderdetails AS OD 
    ON O.orderNumber = OD.orderNumber
WHERE
    O.status <> 'Cancelled'
GROUP BY 
    `YEAR`,
    `MONTH`
ORDER BY
    `YEAR`,
    `MONTHLY REVENUE`DESC;

