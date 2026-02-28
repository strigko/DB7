CREATE PROCEDURE GetProductsByCategory
    @CategoryName NVARCHAR(100)
AS
BEGIN
    SELECT p.*, c.Name AS Category, m.Name AS Manufacturer
    FROM Products p
    JOIN Categories c ON p.CategoryId = c.Id
    JOIN Manufacturers m ON p.ManufacturerId = m.Id
    WHERE c.Name = @CategoryName
    AND p.Quantity > 0
END