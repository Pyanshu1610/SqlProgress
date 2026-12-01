/*SELECT country,COUNT(id) as Number
FROM customers
GROUP BY country
*/
/*SELECT country,score
from customers 
where score>=500
order by score asc*/
/*select country,SUM(score) as total_sum
from customers
group by country
having SUM(score)>800*/
/*SELECT country,AVG(score)as Average
from customers
Where score!=0
group by country
having AVG(score)>430*/
/*Select distinct
country 
from customers*/
/*select top 3
* 
from customers
*/
/*select top 3
*
from customers 
order by score desc*/
-- this is the customer table
Select *
from customers
-- This is the order table
select *
from orders
select country,'new customers' as Customer/*static value*/
from customers