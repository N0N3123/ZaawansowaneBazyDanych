-- =============================================
-- Bartosz
-- Banach
-- 231430
-- =============================================
-- X = B
-- N = 0
-- Y = 231430
-- =============================================
-- Zadanie 1
-- =============================================
-- Do każdego zapytania są wyniki
-- =============================================
-- Zadanie 2
-- =============================================
 declare @Litera char(1) = 'B';
 declare @Cyfra int = 0;
 select CustomerId, FirstName, LastName
 from SalesLT.Customer
 where LastName like @Litera + '%' and CustomerID % 10 = @Cyfra
-- =============================================
-- Zadanie 3
-- =============================================
declare @Produkty table (
	ProductID int primary key,
	Name nvarchar(50),
	ListPrice money);
insert into @Produkty (ProductID, Name, ListPrice)
select p.ProductID, p.Name, p.ListPrice
from SalesLT.Product as p
where Name like '%B%'
select *
from @Produkty
-- =============================================
-- Zadanie 4
-- =============================================
create table #KlienciMiasta(
CustomerID int, --jak dawałem primary key to był jakiś błąd, bez tego działa
FirstName nvarchar(30),
LastName nvarchar(30),
City nvarchar(50))
insert into #KlienciMiasta (CustomerID, FirstName, LastName, City)
select c.CustomerID, c.FirstName, c. LastName, a.City
from SalesLT.CustomerAddress as ca join SalesLT.Customer as c 
on ca.CustomerID = c.CustomerID
join SalesLT.Address as a
on ca.AddressID=a.AddressID
where a.City like 'B%';
select *
from #KlienciMiasta
drop table #KlienciMiasta

-- =============================================
-- Zadanie 5
-- =============================================
create schema Student_430
authorization dbo;
create table Student_430.ProduktyB(
ProductID int primary key,
Name nvarchar(100),
Category nvarchar(100),
ListPrice money)
insert into Student_430.ProduktyB
select p.ProductId, p.Name, pc.Name, p.ListPrice
from SalesLT.Product as p join SalesLT.ProductCategory as pc
on p.ProductCategoryID = pc.ProductCategoryID
where pc.Name like '%B%'
select *
from Student_430.ProduktyB
-- =============================================
-- Zadanie 6
-- =============================================
declare @Podsumowanie table (
Category nvarchar(100),
SredniaCeny money);
insert into @Podsumowanie
select pc.Name, avg(p.ListPrice)
from SalesLT.ProductCategory as pc join SalesLT.Product as p
on pc.ProductCategoryID=p.ProductCategoryID
where pc.ProductCategoryID % 10 = 0
group by pc.Name
select *
from @Podsumowanie
-- =============================================
-- Zadanie 7
-- =============================================
create schema [231430]
authorization dbo;

alter schema [231430] transfer SalesLT.Customer;
alter schema [231430] transfer SalesLT.CustomerAddress;