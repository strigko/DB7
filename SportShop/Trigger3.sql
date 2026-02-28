CREATE PROCEDURE GetTop3OldestCustomers
AS
BEGIN
    SELECT TOP 3 *
    FROM Customers
    ORDER BY RegistrationDate ASC
END