/* 
Inventory Valuation & Low Stock Alert:
Which products have fewer than 1,000 units in stock, 
and what is the total potential retail value 
sitting in our warehouse 
for each product line?
 */

SELECT 
    productCode AS `PRODUCT CODE`,
    PRODUCTLINE AS `PRODUCT LINE`,
    quantityInStock AS `QUANTITY IN STOCK`,
    ROUND(quantityInStock*MSRP) AS `POTENTIAL RETAIL VALUE`
FROM
    PRODUCTS
WHERE 
    QUANTITYINSTOCK < 1000
ORDER BY
    `POTENTIAL RETAIL VALUE` DESC,
    `QUANTITY IN STOCK` DESC;
