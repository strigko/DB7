CREATE PROCEDURE GetBestSeller
AS
BEGIN
    SELECT TOP 1 s.Id, s.FirstName, s.LastName,
           SUM(sa.TotalAmount) AS TotalSales
    FROM Sellers s
    JOIN Sales sa ON s.Id = sa.SellerId
    GROUP BY s.Id, s.FirstName, s.LastName
    ORDER BY TotalSales DESC
END