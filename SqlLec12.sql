select dateAdd(year,2,OrderDate) Added from Sales.Orders
select *
from Sales.Employees
-- Calculte the age of Employees
select datediff(year,BirthDate,GetDate())
from Sales.Employees
--Calculate average shipping duration in days for each month
select *
from Sales.Orders

select 
datepart(month,ShipDate),AVG(datediff(day,OrderDate,ShipDate))
from Sales.Orders
group by datepart(month,ShipDate)

--Number of days betwen present and previous order
select
OrderId,OrderDate,Lag(OrderDate) over(order by OrderDate),datediff(day,Lag(OrderDate) over(order by OrderDate),OrderDate)
from Sales.Orders

-- is date check
select isdate('123')
select isdate('2025-08-20')
select isdate('2025')

select OrderDate,case when isdate(OrderDate)=1 then Cast(OrderDate as Date) end 
from(Select '2025-08-11' OrderDate
union Select '2025-09-23'
union select '2025-08'
) t