--Joins
select *
from customers

select *
from orders

select *
from customers
Inner join orders
on id=customer_id

select 
customers.id,
customers.first_name,
orders.order_id,
orders.order_date
from customers
inner join orders
on id=customer_id

select 
c.id,
c.first_name,
o.order_id,
o.order_date
from customers as c
inner join orders as o
on c.id=o.customer_id