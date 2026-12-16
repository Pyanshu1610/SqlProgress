--Functions
select *
from customers

select first_name,country,Concat(first_name,country)as Fc
from customers

select first_name,country,Lower(first_name) as Lower_First_Name
from customers

select first_name,country,Upper(first_name) as Upper_First_Name
from customers

select first_name,
len(first_name)as Length ,
len(trim(first_name)) as After_Trim
from customers
where len(first_name)!=len(trim(first_name))

select '123455' , replace('123455','1','3') 

select first_name,Left(first_name,2)as length
from customers

select first_name,substring(trim(first_name),2,len(first_name)-1)
from customers
select 3.516,round(3.516,2),round(3.516,1)as round1,round(3.516,0)
select -10, abs(-10)as Absolute