/*SELECT country,COUNT(id) as Number
FROM customers
GROUP BY country
*/
/*SELECT country,score
from customers 
where score>=500
order by score asc*/
select country,count(id) as Number
from customers
group by country
order by Number asc,country asc