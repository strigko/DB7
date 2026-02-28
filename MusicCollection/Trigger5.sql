CREATE PROCEDURE DeleteDisksByStyle
    @StyleName NVARCHAR(100)
AS
BEGIN
    DECLARE @DeletedCount INT;

    SELECT @DeletedCount = COUNT(*)
    FROM Disks d
    JOIN Styles s ON d.StyleId = s.Id
    WHERE s.Name = @StyleName;

    DELETE d
    FROM Disks d
    JOIN Styles s ON d.StyleId = s.Id
    WHERE s.Name = @StyleName;

    SELECT @DeletedCount AS DeletedDisks;
END