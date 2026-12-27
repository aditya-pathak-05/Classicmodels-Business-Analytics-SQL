/*
Market Basket Analysis (Product Affinity): 
Which two products are most frequently bought together in
the exact same order?
*/

SELECT
    A.PRODUCTCODE AS `PRODUCT CODE (A)`,
    P1.PRODUCTNAME AS `PRODUCT NAME (A)`,
    B.PRODUCTCODE AS `PRODUCT CODE (B)`,
    P2.PRODUCTNAME AS `PRODUCT NAME (B)`,
    COUNT(DISTINCT A.orderNumber) AS `TIMES BOUGHT TOGETHER`
FROM 
    ORDERDETAILS AS A 
INNER JOIN ORDERS AS O
    ON A.orderNumber=O.orderNumber
INNER JOIN ORDERDETAILS AS B
    ON A.ORDERNUMBER=B.ORDERNUMBER AND
    A.productCode<B.productCode
INNER JOIN PRODUCTS AS P1
    ON P1.productCode=A.productCode
INNER JOIN PRODUCTS AS P2
    ON P2.productCode=B.productCode
WHERE 
    O.status <> 'Cancelled'
GROUP BY
    A.PRODUCTCODE,
    P1.PRODUCTNAME,
    B.PRODUCTCODE,
    P2.PRODUCTNAME
ORDER BY
    `TIMES BOUGHT TOGETHER` DESC
LIMIT 100;


