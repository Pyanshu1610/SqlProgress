--Date and Time Functions
select OrderID,CreationTime,'2015-11-11' as Birthdate,GetDate() as CurrentTime
from Sales.Orders

select CreationTime,Day(CreationTime) as DayOnly
from Sales.Orders

select CreationTime,DatePart(year,CreationTime) Year_C,
DatePart(month,CreationTime) Month_C,DateName(weekday,CreationTime) Date_C,DatePart(hour,CreationTime) Hour_C
,DatePart(week,CreationTime) Week
,DatePart(quarter,CreationTime)
from Sales.Orders

select CreationTime,DateName(month,CreationTime)as Month
from Sales.Orders