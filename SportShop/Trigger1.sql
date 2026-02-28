CREATE PROCEDURE GetAllProducts
AS
BEGIN
    SELECT p.*, c.Name AS Category, m.Name AS Manufacturer
    FROM Products p
    JOIN Categories c ON p.CategoryId = c.Id
    JOIN Manufacturers m ON p.ManufacturerId = m.Id
END