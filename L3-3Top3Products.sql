/*
Top 3 Products per Product Line: Clients love "Top N per category" reports.
Use DENSE_RANK() partitioned by productLine to find the top 3 
best-selling products (by revenue) within each product line.
 */

WITH PLR AS (
    SELECT 
        P.PRODUCTLINE AS `PRODUCT LINE`,
        P.PRODUCTNAME AS `PRODUCT NAME`,
        SUM(OD.QUANTITYORDERED * OD.PRICEEACH) AS `REVENUE`
    FROM
        PRODUCTS AS P
    INNER JOIN 
        orderdetails AS OD ON OD.productCode= P.productCode
    GROUP BY
        P.productLine, P.productName
    ORDER BY
        `REVENUE` DESC
),
`RANKING` AS(
    SELECT 
        PLR.`PRODUCT LINE` AS `PRODUCT LINE NAME`,
        PLR.`PRODUCT NAME` AS `PRODUCT NAME`,
        PLR.`REVENUE` AS `PRODUCT LINE TOTAL REVENUE`,
        DENSE_RANK() OVER (PARTITION BY PLR.`PRODUCT LINE` ORDER BY PLR.`REVENUE` DESC) AS `RANK`
    FROM 
        PLR
    
)

SELECT * FROM `RANKING`
WHERE `RANKING`.`RANK` <=3;