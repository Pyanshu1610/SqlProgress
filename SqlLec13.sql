select *
from Sales.Employees
select isnull(ManagerID,11)
from Sales.Employees

select CustomerID,Score,avg(coalesce(score,0)) Over() Average
from Sales.Customers
select CustomerID,Score,avg(Score) Over() Average
from Sales.Customers

--display the full names of the customers in the single field
select CustomerID,FirstName,LastName,FirstName+isnull(LastName,'') FullName,Score+10
from Sales.Customers

select *
from Sales.Customers

select Score,isnull(Score,1000)
from Sales.Customers
order by isnull(Score,1000)
 
select isnull(Score,0) New
from Sales.Customers
order by New desc

select Score
from Sales.Customers
order by case when Score is null then 1 else 0 end,Score

-- divide sales by quantity
select Sales,Quantity,Sales/(nullif(Quantity,0)) Price
from Sales.Orders