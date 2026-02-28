CREATE PROCEDURE GetMostPopularManufacturer
AS
BEGIN
    SELECT TOP 1 m.Name,
           SUM(sa.TotalAmount) AS TotalSales
    FROM Manufacturers m
    JOIN Products p ON m.Id = p.ManufacturerId
    JOIN Sales sa ON p.Id = sa.ProductId
    GROUP BY m.Name
    ORDER BY TotalSales DESC
END