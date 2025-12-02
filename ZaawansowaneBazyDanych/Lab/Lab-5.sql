--================================
--Bartosz
--Banach
--231430
--================================

--================================
--Zadanie 1
--================================
create schema B0_surname
go

create type [B0_surname].Nazwisko from nvarchar(50) not null;
go
alter table [231430].Customer
alter column LastName [B0_surname].Nazwisko
--================================
--Zadanie 2
--================================
begin tran;
select * from SalesLT.ProductDescription
where ProductDescriptionID>0
insert into SalesLT.ProductDescription (Description, ModifiedDate) values ('maciej', getdate())
--nie udało mi się zrobić tego zadania, nie wiedziałem jak

--================================
--Zadanie 3
--================================
begin tran;
update top(10) SalesLT.ProductDescription
set Description = 'Barry'
select * from SalesLT.ProductDescription
where Description= 'Barry' -- 10 opisów "Barry"
insert into [231430].Customer (FirstName, LastName, CompanyName, EmailAddress, Phone, PasswordHash, PasswordSalt)
values ('Maciej','Skowyrski','Costam','cos22tam@gmail.com','535-131-3121','HASHEDPASSWORD','SALT'),
('Grzegorz','Maciaszek','Costam','cos1tam@gmail.com','525-131-3121','HASHEDPASSWORD','SALT'),
('Gregori','Jakistam','Costam','co33stam@gmail.com','515-131-3121','HASHEDPASSWORD','SALT'),
('Spider','man','Costam','cos22tam@gmail.com','565-131-3121','HASHEDPASSWORD','SALT'),
('Bruce','Wayne','Costam','cost11am@gmail.com','555-121-3121','HASHEDPASSWORD','SALT'),
('Sabrina','Carpenter','Costam','cos33tam@gmail.com','555-111-3121','HASHEDPASSWORD','SALT'),
('Stefan','Burnett','Costam','co4stam@gmail.com','555-131-3421','HASHEDPASSWORD','SALT'),
('Tyler','Okonma','Costam','cos5tam@gmail.com','555-161-3121','HASHEDPASSWORD','SALT'),
('Kendrick','Lamar','Costam','cos1tam@gmail.com','555-181-3121','HASHEDPASSWORD','SALT'),
('Drake','xd','Costam','cost22am@gmail.com','555-131-1221','HASHEDPASSWORD','SALT')
select top(10) * from [231430].Customer 
order by CustomerID desc -- 10 dodanych przeze mnie customerów

delete from Student_430.ProduktyB -- nie wiedziałem co oznacza "modyfikujące" więc stwierdziłem, że skoro był już update i insert to zrobie delete
where Category = 'Road Bikes'
select * from Student_430.ProduktyB -- (przed truncate) 0 produktów z kategorią "Road Bikes"

truncate table Student_430.ProduktyB -- wiem, że dwa razy używam tej samej tabeli, ale to chyba jedyna gdzie nie będzie jakiegoś errora.
select * from Student_430.ProduktyB -- pusty select

rollback;
select * from SalesLT.ProductDescription
where Description = 'Barry' -- pusty select
select top(10) * from [231430].Customer -- brak customerów dodanych w transakcji
select * from Student_430.ProduktyB -- niepusty select, wraz z produktami z kategorią "Road Bikes"
--Stało się tak, ponieważ  transakcje w sql są atomiczne, czyli albo wykonywane są wszystkie polecenia (po commit) albo żadne (po rollback).
--================================
--Zadanie 4
--================================
begin tran;
update top(10) SalesLT.ProductDescription
set Description = 'Barry'
select * from SalesLT.ProductDescription
where Description= 'Barry' -- 10 opisów "Barry"
insert into [231430].Customer (FirstName, LastName, CompanyName, EmailAddress, Phone, PasswordHash, PasswordSalt)
values ('Maciej','Skowyrski','Costam','cos22tam@gmail.com','535-131-3121','HASHEDPASSWORD','SALT'),
('Grzegorz','Maciaszek','Costam','cos1tam@gmail.com','525-131-3121','HASHEDPASSWORD','SALT'),
('Gregori','Jakistam','Costam','co33stam@gmail.com','515-131-3121','HASHEDPASSWORD','SALT'),
('Spider','man','Costam','cos22tam@gmail.com','565-131-3121','HASHEDPASSWORD','SALT'),
('Bruce','Wayne','Costam','cost11am@gmail.com','555-121-3121','HASHEDPASSWORD','SALT'),
('Sabrina','Carpenter','Costam','cos33tam@gmail.com','555-111-3121','HASHEDPASSWORD','SALT'),
('Stefan','Burnett','Costam','co4stam@gmail.com','555-131-3421','HASHEDPASSWORD','SALT'),
('Tyler','Okonma','Costam','cos5tam@gmail.com','555-161-3121','HASHEDPASSWORD','SALT'),
('Kendrick','Lamar','Costam','cos1tam@gmail.com','555-181-3121','HASHEDPASSWORD','SALT'),
('Drake','xd','Costam','cost22am@gmail.com','555-131-1221','HASHEDPASSWORD','SALT')
select top(10) * from [231430].Customer 
order by CustomerID desc -- 10 dodanych przeze mnie customerów

delete from Student_430.ProduktyB -- nie wiedziałem co oznacza "modyfikujące" więc stwierdziłem, że skoro był już update i insert to zrobie delete
where Category = 'Road Bikes'
select * from Student_430.ProduktyB -- (przed truncate) 0 produktów z kategorią "Road Bikes"

truncate table SalesLt.Address

truncate table Student_430.ProduktyB -- wiem, że dwa razy używam tej samej tabeli, ale to chyba jedyna gdzie nie będzie jakiegoś errora.
select * from Student_430.ProduktyB -- pusty select
WAITFOR DELAY '00:05:0'
rollback;
-- w oddzielnej sesji:
set transaction isolation level READ UNCOMMITED;
select * from SalesLT.ProductDescription where Description='Barry';
select top(10) * from [231430].Customer
order by CustomerID desc
select * from Student_430.ProduktyB -- każdy select dobrze działał (pierwszy pokazywał opisy "Barry", drugi nowych customerow z transakcji) poza tym. Ten bardzo 
--długo się executował, możliwe, że ze względu na to, że używam zarówno delete jak i truncate na tej tabeli. Próbowałem innych tabel, ale zawsze wyskakiwał błąd 
--związany z relacjami.
--================================
--Zadanie 5
--================================
begin try
select * from SalesLT.Address
where AddressID = 'maciek'
end try
begin catch
select ERROR_NUMBER() as ErrorNumber,
ERROR_MESSAGE() as ErrorMessage,
ERROR_SEVERITY() as ErrorSeverity,
ERROR_LINE() as ErrorLine;
end catch;
--================================
select top 1 * from SalesLT.Product
order by ListPrice desc
--================================
--Zadanie 6 
--================================
--Proces biznesowy: Aktualizacja ceny produktu w tabeli SalesLT.Product
--Założenia: użytkownik podaje ProductID oraz nową cenę NewPrice, proces sprawdza, czy produkt istnieje, czy NewPrice>0, 
--czy NewPrice nie przekracza 10000 (obecnie największy ListPrice w bazie to 3578.27 (sprawdzone selectem powyżej), więc wyższe ceny mogą
--być błędem użytkownika, zatem ten proces będzie to walidował) oraz czy NewPrice nie jest za duży bądź za mały względem poprzedniej ceny.
--Ustaliłem, że punktem granicznym będzie szcześciokrotność ceny. Zatem proces sprwadza, czy NewPrice nie jest większy niż ListPrice*6 (przy niektórych produktach warunek
--od razu będzie spełniony, przez poprzedni) i czy nie jest mniejszy niż ListPrice/6
--Możliwe błędy: błędne ProductID, NewPrice<0, NewPrice>10000, NewPrice>ListPrice*6, NewPrice<ListPrice/6
declare @ProductID int = 680
declare @NewPrice money = 1430
declare @ListPrice money
select @ListPrice=ListPrice from SalesLT.Product
where ProductID = @ProductID
begin try
if @ListPrice is null or @NewPrice<0 or @NewPrice<@ListPrice/6 or @NewPrice>@ListPrice*6 or @NewPrice>10000
begin
select ListPrice/0 from SalesLT.Product where ProductID=680 
end
else
begin
update SalesLT.Product 
set ListPrice=@NewPrice
where ProductID=@ProductID
select ProductID, ListPrice from  SalesLT.Product 
where ProductID=@ProductID
end
end try
begin catch
print 'Dane są błędne.'
print ERROR_MESSAGE()
end catch
go
--================================
--Zadanie 7
--================================
select ListPrice from SalesLT.Product
where ProductID=680 
declare @ProductID int = 680
declare @NewPrice money = 2431.50
declare @ListPrice money
begin tran
select @ListPrice=ListPrice from SalesLT.Product
where ProductID = @ProductID
update SalesLT.Product 
set ListPrice=@NewPrice
where ProductID=@ProductID
begin try
if @ListPrice is null
begin 
select ListPrice/0 from SalesLT.Product where ProductID=680
end
end try
begin catch
print 'Produkt o podanym ID nie istnieje.'
rollback tran
end catch
begin try
if @NewPrice<0 or @NewPrice<@ListPrice/6 or @NewPrice>@ListPrice*6 or @NewPrice>10000
begin
select ListPrice/0 from SalesLT.Product where ProductID=680
end
end try
begin catch
print 'Podana cena jest niezgodna z kryteriami'
rollback tran
end catch
commit
