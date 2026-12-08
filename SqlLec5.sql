select *
from customers
where country!='Germany'

select *
from customers
where score>500


select *
from customers
where country='USA' AND score>500


select *
from customers
where country='USA' or score>500

select *
from customers 
where not score<500

select *
from customers
where score between 100 and 500

select *
from customers
where country in('Germany','USA')

select *
from customers
where country like 'U%'

select *
from customers
where first_name like '%r%'

select *
from customers
where first_name like '__r%'