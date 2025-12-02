--=====================================
--Bartosz
--Banach
--231430
--=====================================

--=====================================
--Zadanie 1 -- Błąd
--=====================================
declare @ProductInfo nvarchar(max) = N'
{
"product" : [
{"ProductID": "680", "NewPrice": "700"},
{"ProductID": "706", "NewPrice": "2137"},
{"ProductID": "707", "NewPrice": "670"},
{"ProductID": "708", "NewPrice": "69"},
{"ProductID": "709", "NewPrice": "420"}
]}';
go
create view SalesLT.v_Product as 
select p.ProductID, p.Name, i.NewPrice, i.NewPrice - p.ListPrice as Różnica
from SalesLT.Product as p
inner join openjson(@ProductInfo)  
	with (
		ProductID int '$.ProductID', NewPrice money '$.NewPrice') as i
on p.ProductID = i.ProductID;
go
--Nie udało się wykonać zadania, nie można użyć zmiennej w widoku, jeśli jest ona definiowana poza widokiem
--=====================================
--Zadanie 2
--=====================================
create view Student_430.TheBestCustomers as 
select c.CustomerID, c.FirstName, c.LastName, h.TotalDue
from [231430].Customer as c 
inner join SalesLT.SalesOrderHeader as h
on c.CustomerID=h.CustomerID
where h.TotalDue>40000.00 
-- każdy klient w tabeli SalesLT.SalesOrderHeader złożył tylko jedno zamówienie, więc to ile zapłacił jest w zasadzie 
-- jedyną rzeczą na podstawie której możemy porównywać klientów, dlatego stwierdziłem, że zamówienie powyżej 40 tyś. będzie wyznacznikiem.
go
select *
from Student_430.TheBestCustomers
go
--=====================================
--Zadanie 3
--=====================================
create function Student_430.ufn_ProductsJsonByCategory 
(
@CategoryName nvarchar(50)
)
returns nvarchar(max)
as
begin
	declare @ProductInfo nvarchar(max);
	set @ProductInfo = ( 
	select p.ProductID, p.Name,p.Color, p.ListPrice as Cena, p.Size
	from SalesLT.Product as p
	inner join SalesLT.ProductCategory as pc
	on p.ProductCategoryID=pc.ProductCategoryID
	where pc.Name=@CategoryName
	for json path, root('Products')
	);
	return @ProductInfo;
end;
go
select Student_430.ufn_ProductsJsonByCategory('Road frames')
go
--=====================================
--Zadanie 4
--=====================================
create function Student_430.ufn_IsPriceHigherThanCurrent
( 
@jsondata nvarchar(max)
)
returns bit
as
begin
	declare @ProductID int
	declare @JsonPrice money
	declare @ListPrice money
	declare @Result bit
	select @ProductID = ProductID, @JsonPrice = JsonPrice
	from openjson(@jsondata)
	with (ProductID int '$.ProductID', JsonPrice money '$.JsonPrice');
	select @ListPrice = ListPrice
	from SalesLT.Product
	where ProductId = @ProductID
	if (@JsonPrice>@ListPrice)
		set @Result = 1
	else
		set @Result = 0
	return @Result;
end;
go
declare @json nvarchar(max) = N'{
    "ProductID": 707,
    "JsonPrice": 20
}';
declare @json2 nvarchar(max) = N'{
    "ProductID": 707,
    "JsonPrice": 2000
}';

select Student_430.ufn_IsPriceHigherThanCurrent(@json) as IsHigher;
select Student_430.ufn_IsPriceHigherThanCurrent(@json2) as IsHigher;
go
--=====================================
--Zadanie 5
--=====================================
create function Student_430.ufn_PriceHigherOrLower
(
	@jsondata nvarchar(max)
)
returns table
as
return
(
	select
		p.ProductID,
		p.Name,
		p.ListPrice,
		Student_430.ufn_IsPriceHigherThanCurrent(@jsondata) as IsHigher
	from SalesLT.Product as p
	where p.ProductID = (
	select ProductId from openjson(@jsondata) with (ProductID int '$.ProductID')
	)
);
go
declare @json nvarchar(max) = N'{
    "ProductID": 707,
    "JsonPrice": 2000
}';
declare @json2 nvarchar(max) = N'{
    "ProductID": 707,
    "JsonPrice": 20
}';

select * from Student_430.ufn_PriceHigherOrLower(@json);
select * from Student_430.ufn_PriceHigherOrLower(@json2);

--=====================================
--Zadanie 6 --Błąd
--=====================================
create table #TopProducts
(
	ProductId int primary key,
	Name nvarchar(50),
	ListPrice money,
	TotalSales money
)

insert into #TopProducts 
select top(25) p.ProductID, p.Name, p.ListPrice, sum(od.LineTotal) 
from SalesLT.Product as p
inner join SalesLT.SalesOrderDetail as od
on p.ProductID=od.ProductID
group by p.ProductID, p.Name, p.ListPrice
order by sum(od.LineTotal) desc
select *
from #TopProducts
go
create function Student_430.ufn_CalcAdjustedPrices()
returns table
as
return 
(
	select 
		ProductID, Name, ListPrice, TotalSales, ListPrice, ListPrice - (ListPrice*0.00) as AdjustedPrice
	from #TopProducts
)
--Wygląda na to, że funkcje nie mogą uzyskać dostępu do tabel tymczasowych, zatem zadanie jest niewykonalne
--ale zadanie i tak dokończe tak jakby działało, nie jestem pewien czy dobrze
declare @Summary table
(
	ProductID int,
	Name nvarchar(50),
	ListPrice money,
	TotalSales money,
	AdjustedPrice money
)
insert into @Summary
select *
from Student_430.ufn_CalcAdjustedPrices();
go
--=====================================
--Zadanie 7
--=====================================
--problem 1: (iTVF) Darmowa dostawa od pewnej wartości LineTotal w tabeli SalesLT.SalesOrderDetail
--Funkcja będzie wyświetlać tylko dostawy, gdzie LineTotal jest większy lub równy podanej wartości
create function Student_430.ufn_FreeShippment
(
   @MinimumPrice money
)
returns table
as
return
(
	select SalesOrderID, sum(LineTotal) as WartoscZamowienia
	from SalesLt.SalesOrderDetail
	group by SalesOrderID
	having sum(LineTotal)>=@MinimumPrice
)
go
select * 
from Student_430.ufn_FreeShippment(5000);
go
--problem 2: (mTVF) Obliczenie średniej wartości produktów dla wybranej kategorii
create function Student_430.ufn_CategoryAverage
(
 @CategoryName nvarchar(50)
)
returns @Result table
(
	CategoryID int,
	CategoryName nvarchar(50),
	AvgPrice money
)
as 
begin
	insert into @Result
	select pc.ProductCategoryID, pc.Name, avg(p.ListPrice)
	from SalesLT.ProductCategory as pc 
	inner join SalesLT.Product as p 
	on pc.ProductCategoryID = p.ProductCategoryID
	where pc.Name = @CategoryName
	group by pc.ProductCategoryID, pc.Name
return
end;
go
select * from Student_430.ufn_CategoryAverage('Brakes')
go
--Problem 3: Firma chce wysłać newsletter do klientów, którzy łącznie wydali określoną kwotę, bądź więcej (z biegiem czasu może się to zmienić, dlatego widok jest dobrą opcja)
create view Student_430.v_Newsletter as
select c.CustomerID, c.FirstName, c.LastName, oh.TotalDue, c.EmailAddress
from [231430].Customer as c 
inner join SalesLT.SalesOrderHeader as oh
on c.CustomerID=oh.CustomerID
where oh.TotalDue>5000
go
select * 
from Student_430.v_Newsletter
go
--Prolbem 4: Firma chce funkcje, która oblicza o ile procent ListPrice jest wyższy niż StandardCost, łatwo można ocenić marżę produktu.
create function Student_430.ufn_ProductMargin
(
@ProductId int
)
returns decimal(10,2)
as
begin
	declare @Margin decimal(10,2) = 0.00;
	declare @ListPrice money
	declare @StandardCost money
	select @ListPrice = ListPrice, @StandardCost = StandardCost
	from SalesLT.Product
	where ProductID = @ProductID
	set @Margin = ((@ListPrice-@StandardCost)/@StandardCost)*100
return @Margin
end;
go
select Student_430.ufn_ProductMargin(680) as Marża