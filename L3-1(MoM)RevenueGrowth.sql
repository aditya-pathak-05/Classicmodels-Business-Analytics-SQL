/*
Month-over-Month (MoM) Revenue Growth: Using a CTE and the LAG()
window function, display each month's total revenue alongside 
the previous month's revenue and the percentage growth/drop.
*/

WITH MR AS (
    SELECT
        EXTRACT (YEAR FROM O.ORDERDATE) AS YEAR,
        EXTRACT (MONTH FROM O.ORDERDATE) AS MONTH,
        SUM(OD.QUANTITYORDERED * OD.PRICEEACH) AS `MONTHLY REVENUE`
    FROM 
        ORDERS AS O
    INNER JOIN
        orderdetails AS OD ON OD.orderNumber=O.orderNumber
    WHERE
        O.status <> 'Cancelled'
    GROUP BY
        YEAR, MONTH
    ORDER BY
        YEAR, MONTH
),
PMR AS(
    SELECT
        YEAR,
        MONTH,
        `MONTHLY REVENUE`,
        LAG(`MONTHLY REVENUE`,1,0) OVER (PARTITION BY YEAR ORDER BY year) AS `PREVIOUS MONTH REV`
    FROM
        MR
)
SELECT
    PMR.YEAR,
    PMR.MONTH,
    PMR.`MONTHLY REVENUE`,
    PMR.`PREVIOUS MONTH REV`,
    ROUND(((`MONTHLY REVENUE` - `PREVIOUS MONTH REV`)/`PREVIOUS MONTH REV`)*100) AS `GROWTH/DROP %`
FROM
    PMR
ORDER BY
    YEAR, MONTH;
