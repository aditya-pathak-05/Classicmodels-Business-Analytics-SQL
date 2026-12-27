/*
Customer Retention & Churn Risk:
Find the date of each customer's first order, 
their most recent order, and the number of days between 
their last order and the dataset's maximum order date 
(2005-05-31). Flag customers who haven't ordered in over
180 days as 'Churn Risk'.
*/

WITH DG AS(
    SELECT
        O.CUSTOMERNUMBER AS `CID`,
        MIN(O.ORDERDATE) AS `FOD`,
        MAX(O.ORDERDATE) AS `ROD`,
        DATEDIFF((SELECT MAX(O.ORDERDATE) FROM ORDERS AS O WHERE O.status <> 'Cancelled'),MAX(O.ORDERDATE)) AS `DD`
    FROM 
        ORDERS AS O
    WHERE 
        O.status <> 'Cancelled'
    GROUP BY
        `CID`
)
SELECT
    DG.`CID` AS `CUSTOMER ID`,
    DG.`FOD` AS `FIRST ORDER DATE`,
    DG.`ROD` AS `RECENT ORDER DATE`,
    DG.`DD` AS `DATE DIFFERENCE`,
    CASE
        WHEN DG.`DD` > 180 THEN 'Churn Risk'
    ELSE '-'
    END AS `REMARKS`
FROM 
    DG
ORDER BY
    `CUSTOMER ID` ASC;

