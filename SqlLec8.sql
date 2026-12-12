-- Set Operations
select *
from Sales.Customers
select *
from Sales.Employees
select CustomerID,FirstName,LastName
from Sales.Customers
Union
Select EmployeeID,FirstName,LastName
from Sales.Employees

select CustomerID,FirstName,LastName
from Sales.Customers
Union All
Select EmployeeID,FirstName,LastName
from Sales.Employees

select CustomerID,FirstName,LastName
from Sales.Customers
Except
Select EmployeeID,FirstName,LastName
from Sales.Employees

select FirstName,LastName
from Sales.Employees
Except
select FirstName,LastName
from Sales.Customers