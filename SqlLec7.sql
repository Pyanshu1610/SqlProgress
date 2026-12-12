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

-- Use sales Database for the following query to run
select 
o.OrderID,o.Sales,
c.FirstName as CustomerFirstName,c.LastName as CustomerLastName,
p.Product,p.Price,
e.FirstName as EmployeeFistName,e.LastName as EmployeeLastName
from Sales.Orders as o
left join Sales.Customers as c
on o.customerId=c.customerId
left join Sales.Products as p
on o.ProductID=p.ProductID
left join Sales.Employees as e
on o.SalesPersonID=e.EmployeeID