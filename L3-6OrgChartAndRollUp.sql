/*
Org Chart & Manager Roll-up:
Using a self-join on the employees table (reportsTo),
list every employee alongside their manager's full name 
and job title. Then calculate how much total team 
revenue each Sales Manager oversees.
*/

SELECT
    E.EMPLOYEENUMBER AS `EMPLOYEE ID`,
    CONCAT(E.FIRSTNAME,' ', E.LASTNAME) AS `EMPLOYEE NAME`,
    E.reportsTo AS `MANAGER ID`,
    E.JOBTITLE AS `JOB TITLE`
FROM
    employeeS AS E
ORDER BY
    `EMPLOYEE ID`;

WITH CR AS(
    SELECT
        O.CUSTOMERNUMBER AS `CID`,
        SUM(OD.QUANTITYORDERED * OD.PRICEEACH) AS `REVENUE`,
        C.SALESREPEMPLOYEENUMBER AS `RID`
    FROM ORDERS AS O
    INNER JOIN orderdetails AS OD
        ON O.orderNumber= OD.orderNumber
    INNER JOIN customerS AS C
        ON O.customerNumber=C.customerNumber
    WHERE
        o.status <> 'Cancelled'
    GROUP BY
        `CID`
)

SELECT
    E.reportsTo AS `MANAGER ID`,
    CONCAT(M.FIRSTNAME,' ', M.LASTNAME) AS `MANAGER NAME`,
    ROUND(SUM(CR.`REVENUE`)) AS `TOTAL TEAM REVENUE`
FROM 
    CR    
INNER JOIN employees AS E
    ON E.employeeNumber = CR.`RID`
INNER JOIN EMPLOYEES AS M
    ON E.reportsTo= M.employeeNumber
GROUP BY
    `MANAGER ID`,
    `MANAGER NAME`
ORDER BY
    `TOTAL TEAM REVENUE` DESC;