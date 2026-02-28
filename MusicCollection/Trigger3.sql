CREATE PROCEDURE GetMostPopularStyle
AS
BEGIN
    SELECT TOP 1 s.Name, COUNT(d.Id) AS DiskCount
    FROM Styles s
    JOIN Disks d ON s.Id = d.StyleId
    GROUP BY s.Name
    ORDER BY DiskCount DESC
END