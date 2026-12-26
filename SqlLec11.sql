select OrderID,CreationTime,GetDate(),'2025-08-13'
FROM Sales.Orders

select day(OrderDate)
from Sales.Orders

select year(OrderDate)
from Sales.Orders

select month(OrderDate)
from Sales.Orders

select datepart(month,OrderDate)
from Sales.Orders

select datepart(hour,CreationTime)
from Sales.Orders

select datename(month,CreationTime)
from Sales.Orders

select datename(weekday,CreationTime)
from Sales.Orders

select datetrunc(month,CreationTime)
from Sales.Orders

select datetrunc(day,CreationTime)
from Sales.Orders

select datetrunc(year,CreationTime)
from Sales.Orders

-- group the orders in same month and count how many are there
select datetrunc(month,CreationTime) creation,count(*)
from Sales.Orders
group by datetrunc(month,CreationTime) 

select eomonth(CreationTime) EndMonth
from Sales.Orders

select DatePart(year,OrderDate),Count(*)
from Sales.Orders
group by year(OrderDate)