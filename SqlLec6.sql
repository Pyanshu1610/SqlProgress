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

--Left Join
select *
from customers
left join orders
on id=customer_id

select 
c.id,c.first_name,o.order_id
from customers as c
left join orders as o
on c.id=o.customer_id

-- right join
select 
c.id,c.first_name,o.order_id
from customers as c
right join orders as o
on c.id=o.customer_id
--
select *
from orders
left join customers
on customer_id=id
-- full join
select *
from customers 
full join orders
on id=customer_id