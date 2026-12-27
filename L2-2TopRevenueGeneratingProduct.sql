/*
Top Revenue-Generating Product Lines: Rank all 7 productlines
by total revenue generated, total units sold, and total actual profit
 ((priceEach - buyPrice) * quantityOrdered).
 */

SELECT
    P.productline AS `PRODUCT LINE`,
    ROUND(SUM(OD.quantityOrdered * OD.priceEach), 2) AS `TOTAL REVENUE GENERATED`,
    SUM(OD.quantityOrdered) AS `TOTAL UNITS SOLD`,
    ROUND(SUM((OD.priceEach - P.buyPrice) * OD.quantityOrdered), 2) AS `TOTAL PROFIT`
FROM products AS P
LEFT JOIN orderdetails AS OD
    ON OD.productCode = P.productCode
GROUP BY
    P.productline
ORDER BY
    `TOTAL REVENUE GENERATED` DESC;
