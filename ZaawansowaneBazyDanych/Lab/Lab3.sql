--=====================================================
--==Bartosz
--==Banach
--==231430
--=====================================================
--=====================================================
--Zadanie 1
--=====================================================
--https://github.com/N0N3123/ZaawansowaneBazyDanych

--niestety nie udało mi się utworzyć DACPACa, po kliknięciu "Build" były errory z folderu dbo/functions 
--=====================================================
--Zadanie 2
--=====================================================
ALTER TABLE [231430].[Customer]
ADD 
    SysStartTime datetime2 GENERATED ALWAYS AS ROW START NOT NULL DEFAULT SYSUTCDATETIME(),
    SysEndTime datetime2 GENERATED ALWAYS AS ROW END NOT NULL DEFAULT CONVERT(datetime2, '9999-12-31 23:59:59.9999999'),
    PERIOD FOR SYSTEM_TIME (SysStartTime, SysEndTime);
ALTER TABLE [231430].[Customer]
SET (SYSTEM_VERSIONING = ON (HISTORY_TABLE = [231430].[CustomerHistory]));
--=====================================================
--Zadanie 3
--=====================================================
UPDATE [231430].[Customer]
SET FirstName = 'Eustachy'
WHERE CustomerID in (58, 59, 60, 61, 64, 65, 66, 70, 73, 74);
UPDATE [231430].[Customer]
SET LastName = 'Kowalski'
WHERE CustomerID=58;
UPDATE [231430].[Customer]
SET CompanyName = 'ABC sp. z o.o.'
WHERE CustomerID=58;

INSERT INTO [231430].[Customer]  
    (NameStyle, FirstName, LastName, CompanyName, EmailAddress, Phone, PasswordHash, PasswordSalt, rowguid, ModifiedDate)
VALUES
    (0, 'Maciej', 'Borowik', 'Lab3', 'Maciej.borowik@lab2.com', '555-222-2222',
     'HASHEDPASSWORD2', 'SALT2', NEWID(), GETDATE()),

    (0, 'Borys', 'Bielak', 'Lab3', 'borys.bielak@lab3.com', '555-333-3333',
     'HASHEDPASSWORD3', 'SALT3', NEWID(), GETDATE()),

    (0, 'Robert', 'Bartczak', 'Lab3', 'robert.bartczak@lab4.com', '555-444-4444',
     'HASHEDPASSWORD4', 'SALT4', NEWID(), GETDATE()),

    (0, 'Wojciech', 'Brzeziński', 'Lab3', 'wojciech.brzezinski@lab5.com', '555-555-5555',
     'HASHEDPASSWORD5', 'SALT5', NEWID(), GETDATE()),

    (0, 'Kornelia', 'Barańska', 'Lab3', 'kornelia.baranska@lab6.com', '555-666-6666',
     'HASHEDPASSWORD6', 'SALT6', NEWID(), GETDATE());
--=====================================================
--Zadanie 4
--=====================================================
SELECT 
    CustomerID,
    FirstName,
    LastName,
    CompanyName,
    EmailAddress,
    SysStartTime,
    SysEndTime
FROM [231430].[Customer]
FOR SYSTEM_TIME ALL
WHERE CustomerID = 58
ORDER BY SysStartTime;
--=====================================================
--Zadanie 5
--=====================================================
SELECT 
    CustomerID,
    FirstName,
    LastName,
    CompanyName,
    EmailAddress,
    SysStartTime,
    SysEndTime
FROM [231430].[Customer]
FOR SYSTEM_TIME ALL
ORDER BY SysStartTime desc;
SELECT *
FROM [231430].Customer
FOR SYSTEM_TIME AS OF '2025-11-12 17:42:38'
ORDER BY CustomerID;
--=====================================================
--Zadanie 6
--=====================================================
CREATE XML SCHEMA COLLECTION ProductAttributeSchema AS N'
<xs:schema xmlns:xs="http://www.w3.org/2001/XMLSchema">
  <xs:element name="Attributes" type="AttributesType"/>
  <xs:complexType name="AttributesType">
    <xs:sequence>
      <xs:element name="Weight" type="xs:decimal"/>
      <xs:element name="Height" type="xs:decimal"/>
      <xs:element name="Width" type="xs:decimal"/>
      <xs:element name="Color" type="xs:string"/>
      <xs:element name="Material" type="xs:string"/>
    </xs:sequence>
  </xs:complexType>
</xs:schema>';
CREATE TABLE [SalesLT].[ProductAttribute] (
    ProductAttributeID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL,
    Attributes XML(ProductAttributeSchema) NOT NULL,
    CONSTRAINT FK FOREIGN KEY (ProductID)
        REFERENCES SalesLT.Product(ProductID)
);
--=====================================================
--Zadanie 7
--=====================================================
INSERT INTO SalesLT.ProductAttribute (ProductID, Attributes)
VALUES (710, 
'<Attributes>
<Weight>1.2</Weight>
<Height>10</Height>
<Width>5</Width>
<Color>White</Color>
<Material>Plastic</Material>
</Attributes>'),
       (712, 
'<Attributes>
<Weight>0.8</Weight>
<Height>8</Height>
<Width>4</Width>
<Color>Black</Color>
<Material>Metal</Material>
</Attributes>'),
       (716, 
'<Attributes>
<Weight>2.5</Weight>
<Height>15</Height>
<Width>7</Width>
<Color>Brown</Color>
<Material>Wood</Material>
</Attributes>'),
       (843, 
'<Attributes>
<Weight>3.0</Weight>
<Height>20</Height>
<Width>10</Width>
<Color>Red</Color>
<Material>Leather</Material>
</Attributes>'),
       (870, 
'<Attributes>
<Weight>0.5</Weight>
<Height>5</Height>
<Width>3</Width>
<Color>Blue</Color>
<Material>Glass</Material>
</Attributes>');
--=====================================================
--Zadanie 8
--=====================================================
UPDATE SalesLT.ProductAttribute
SET Attributes.modify('
  replace value of (/Attributes/Color)[1]
  with concat("B", (/Attributes/Color)[1])
');

UPDATE SalesLT.ProductAttribute
SET Attributes.modify('
  replace value of (/Attributes/Material)[1]
  with concat("B", (/Attributes/Material)[1])
');
SELECT ProductID, Attributes
FROM SalesLT.ProductAttribute;
--=====================================================
--Zadanie 9
--=====================================================
DECLARE @json nvarchar(max) = N'{"person": {"name": "Bartosz", "age": 21, "StudentID":123321}}';
SET @json = JSON_MODIFY(@json, '$.person.StudentID', 231430);
SELECT @json
