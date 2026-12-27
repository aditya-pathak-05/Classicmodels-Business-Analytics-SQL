/*
True Revenue vs. Cash Collected:
Calculate the total billed revenue per customer from orderdetails 
(quantityOrdered * priceEach)—excluding 'Cancelled' orders.
Compare this against the actual cash received in the payments table.
 Which customers owe us money (Billed Revenue > Total Paid)?
 */

-- ALL CUSTOMERS

WITH `TRUE REVENUE` AS(
    SELECT 
        O.customerNumber AS `CUSTOMER NUMBER`,
        SUM(OD.quantityOrdered * OD.priceEach) AS `BILLED REVENUE`
    FROM 
        ORDERS AS O
    LEFT JOIN orderdetails AS OD ON OD.orderNumber = O.orderNumber
    WHERE
        O.status <> 'Cancelled'
    GROUP BY
        `CUSTOMER NUMBER`
    ORDER BY
        `BILLED REVENUE` DESC
),
`TOTAL PAID` AS (
    SELECT 
        P.customerNumber AS `CUSTOMER NUMBER`,
        SUM(AMOUNT) AS `TOTAL PAID`
    FROM 
        payments AS P
    GROUP BY
        `CUSTOMER NUMBER`
)

SELECT 
    `TRUE REVENUE`.`CUSTOMER NUMBER` AS `CUSTOMER NUMBER`,
    `TRUE REVENUE`.`BILLED REVENUE` AS `BILLED REVENUR`,
    COALESCE(`TOTAL PAID`,0) AS `TOTAL PAID`
FROM 
    `TRUE REVENUE`
LEFT JOIN 
    `TOTAL PAID` ON `TRUE REVENUE`.`CUSTOMER NUMBER` = `TOTAL PAID`.`CUSTOMER NUMBER`
ORDER BY 
    `BILLED REVENUE` DESC;


-- CUSTOMERS THAT OWE US MONEY

WITH `TRUE REVENUE` AS(
    SELECT 
        O.customerNumber AS `CUSTOMER NUMBER`,
        SUM(OD.quantityOrdered * OD.priceEach) AS `BILLED REVENUE`
    FROM 
        ORDERS AS O
    LEFT JOIN orderdetails AS OD ON OD.orderNumber = O.orderNumber
    WHERE
        O.status <> 'Cancelled'
    GROUP BY
        `CUSTOMER NUMBER`
    ORDER BY
        `BILLED REVENUE` DESC
),
`TOTAL PAID` AS (
    SELECT 
        P.customerNumber AS `CUSTOMER NUMBER`,
        SUM(AMOUNT) AS `TOTAL PAID`
    FROM 
        payments AS P
    GROUP BY
        `CUSTOMER NUMBER`
)
SELECT 
    `TRUE REVENUE`.`CUSTOMER NUMBER` AS `CUSTOMER NUMBER`,
    `TRUE REVENUE`.`BILLED REVENUE` AS `BILLED REVENUE`,
    COALESCE(`TOTAL PAID`,0) AS `TOTAL PAID`
FROM 
    `TRUE REVENUE`
LEFT JOIN 
    `TOTAL PAID` ON `TRUE REVENUE`.`CUSTOMER NUMBER` = `TOTAL PAID`.`CUSTOMER NUMBER`
WHERE
    `BILLED REVENUE` > `TOTAL PAID`
ORDER BY
    `BILLED REVENUE` DESC;


