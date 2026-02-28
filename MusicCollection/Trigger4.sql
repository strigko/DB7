CREATE PROCEDURE GetDiskWithMostSongs
    @StyleName NVARCHAR(100)
AS
BEGIN
    IF @StyleName = 'All'
    BEGIN
        SELECT TOP 1 d.Title, COUNT(sg.Id) AS SongCount
        FROM Disks d
        JOIN Songs sg ON d.Id = sg.DiskId
        GROUP BY d.Title
        ORDER BY SongCount DESC
    END
    ELSE
    BEGIN
        SELECT TOP 1 d.Title, COUNT(sg.Id) AS SongCount
        FROM Disks d
        JOIN Songs sg ON d.Id = sg.DiskId
        JOIN Styles st ON d.StyleId = st.Id
        WHERE st.Name = @StyleName
        GROUP BY d.Title
        ORDER BY SongCount DESC
    END
END