CREATE PROCEDURE DeleteCustomersAfterDate
    @Date DATE
AS
BEGIN
    DECLARE @DeletedCount INT;

    DELETE FROM Sales
    WHERE CustomerId IN (
        SELECT Id FROM Customers
        WHERE RegistrationDate > @Date
    );

    DELETE FROM Customers
    WHERE RegistrationDate > @Date;

    SET @DeletedCount = @@ROWCOUNT;

    SELECT @DeletedCount AS DeletedCustomers;
END