CREATE PROCEDURE CheckManufacturerProducts
    @ManufacturerName NVARCHAR(100)
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM Products p
        JOIN Manufacturers m ON p.ManufacturerId = m.Id
        WHERE m.Name = @ManufacturerName
        AND p.Quantity > 0
    )
        SELECT 'Yes' AS Result
    ELSE
        SELECT 'No' AS Result
END