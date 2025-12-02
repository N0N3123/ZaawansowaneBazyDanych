--================================
-- Bartosz
-- Banach
-- 231430
--================================

--================================
-- Zadanie 1
--================================
SELECT *
FROM SalesLT.Customer
WHERE LastName LIKE 'B%';
--================================
-- Zadanie 2
--================================
SELECT FirstName, LastName, EmailAddress
FROM SalesLT.Customer
WHERE CustomerID LIKE '%0';
--================================
-- Zadanie 3
--================================
SELECT Name, ListPrice, ProductNumber
FROM SalesLT.Product
WHERE Name LIKE '%B%'
ORDER BY ListPrice DESC;
--================================
-- Zadanie 4
--================================
SELECT AVG(ListPrice) AS Srednia
FROM SalesLT.Product
WHERE ProductCategoryID % 10 = 0;
--================================
-- Zadanie 5
--================================
SELECT DISTINCT sa.City
FROM SalesLT.CustomerAddress sca
JOIN SalesLT.Address sa ON sca.AddressID = sa.AddressID
WHERE sa.City LIKE 'B%';
--================================
-- Zadanie 6
--================================
INSERT INTO SalesLT.Customer 
    (NameStyle, FirstName, LastName, CompanyName, EmailAddress, Phone, PasswordHash, PasswordSalt, rowguid, ModifiedDate)
VALUES
    (0, 'Bartosz', 'Banach', 'Lab0', 'bartosz.banach@lab0.com', '555-123-4567',
     'HASHEDPASSWORD', 'SALT', NEWID(), GETDATE());
SELECT *
FROM SalesLT.Customer
WHERE EmailAddress = 'bartosz.banach@lab0.com';
--================================
-- Zadanie 7
--================================
INSERT INTO SalesLT.ProductCategory (Name)
VALUES ('Special-B'), ('Extra-0');
--================================
-- Zadanie 8
--================================
SELECT sp.Name, sp.ProductNumber, pc.Name AS CategoryName, 231430 AS OwnerId
INTO ProductsCategories231430
FROM SalesLT.Product sp
JOIN SalesLT.ProductCategory pc ON sp.ProductCategoryID = pc.ProductCategoryID
WHERE (sp.Name LIKE 'B%B') OR (pc.Name LIKE '%B%');
--================================
-- Zadanie 9
--================================
SELECT CategoryName, COUNT(*) AS LiczbaProduktow
FROM ProductsCategories231430
GROUP BY CategoryName;


