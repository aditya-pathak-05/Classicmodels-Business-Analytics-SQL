/* 
Dead Stock / Unassigned Leads:
Find all customers who currently have a creditLimit of 0.00 
or do not have an assigned sales representative
(salesRepEmployeeNumber IS NULL).
How many are there per country?
*/

SELECT 
    CUSTOMERNUMBER AS `CUSTOMER ID`,
    CUSTOMERNAME AS `CUSTOMER NAME`,
    PHONE AS `CONTACT NUMBER`,
    country AS `COUNTRY`,
    COUNT(*) OVER (PARTITION BY COUNTRY) AS `TOTAL CUSTOMER IN THAT COUNTRY`
FROM 
    CUSTOMERS
WHERE 
    creditLimit = 0 OR 
    salesRepEmployeeNumber = 'NULL'
ORDER BY
    `TOTAL CUSTOMER IN THAT COUNTRY` DESC;