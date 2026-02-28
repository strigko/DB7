CREATE PROCEDURE GetDisksByPublisher
    @PublisherName NVARCHAR(150)
AS
BEGIN
    SELECT d.*, s.Name AS Style, p.Name AS Publisher
    FROM Disks d
    JOIN Styles s ON d.StyleId = s.Id
    JOIN Publishers p ON d.PublisherId = p.Id
    WHERE p.Name = @PublisherName
END