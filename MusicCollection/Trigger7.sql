CREATE PROCEDURE DeleteDisksByWord
    @Word NVARCHAR(100)
AS
BEGIN
    DECLARE @DeletedCount INT;

    DELETE FROM Disks
    WHERE Title LIKE '%' + @Word + '%';

    SET @DeletedCount = @@ROWCOUNT;

    SELECT @DeletedCount AS DeletedDisks;
END