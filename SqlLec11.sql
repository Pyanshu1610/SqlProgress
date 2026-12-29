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

select DateName(month,OrderDate) M,Count(*)
from Sales.Orders
group by datename(month,OrderDate)
order by M desc
-- Orders which were olaced during february
select *
from Sales.Orders
where month(OrderDate)=2

select CreationTime,format(CreationTime,'dd') dd,format(CreationTime,'ddd') ddd,format(CreationTime,'dddd') dddd
,format(CreationTime,'MM-dd-yyyy') MDY,format(CreationTime,'dd-MM-yyyy') EuroFormat
from Sales.Orders

select CreationTime,'Day '+Format(CreationTime,'ddd MMM')+' Q '+dateName(quarter,CreationTime)+' '+ dateName(year,CreationTime) +' '+format(CreationTime,'hh:mm:ss')
from Sales.Orders

select format(OrderDate,'MMM yy') Od,Count(*)
from Sales.Orders
group by format(OrderDate,'MMM yy')

select convert(int,'123') [String to Int]
select convert(date,CreationTime )
from Sales.Orders
-- Usa standard
select convert(varchar,CreationTime,32)
from Sales.Orders
-- Europe standard
select convert(varchar,CreationTime,34)
from Sales.Orders

-- Cast
select cast (123 as varchar),cast('2025-08-11' as datetime)
select CreationTime ,cast(CreationTime as date)
from Sales.Orders