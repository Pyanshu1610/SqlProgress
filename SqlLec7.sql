-- left anti join
select *
from customers
left join orders
on id=customer_id
where customer_id is null

-- right anti join
select *
from customers
right join orders
on id=customer_id
where id is null

select *
from orders
left join customers
on id=customer_id
where id is null

select *
from customers 
full join orders
on id=customer_id
where customer_id is null or id is null