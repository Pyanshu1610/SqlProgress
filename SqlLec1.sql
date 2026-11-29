-- This is a single line comment
/*
   Multi line 
   comment
*/
SELECT *
FROM customers

SELECT *
FROM orders

SELECT 
country,score
FROM customers

SELECT *
FROM customers
WHERE score>500
/*
Retrieve Customers from germany
*/
SELECT *
FROM customers
WHERE country ='Germany'