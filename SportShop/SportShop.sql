DROP TABLE IF EXISTS Sales;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Sellers;
DROP TABLE IF EXISTS Categories;
DROP TABLE IF EXISTS Manufacturers;

CREATE TABLE Manufacturers (
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Categories (
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Products (
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(150) NOT NULL,
    CategoryId INT NOT NULL FOREIGN KEY REFERENCES Categories(Id),
    ManufacturerId INT NOT NULL FOREIGN KEY REFERENCES Manufacturers(Id),
    Price MONEY NOT NULL CHECK (Price > 0),
    Quantity INT NOT NULL CHECK (Quantity >= 0)
);

CREATE TABLE Customers (
    Id INT IDENTITY PRIMARY KEY,
    FirstName NVARCHAR(100) NOT NULL,
    LastName NVARCHAR(100) NOT NULL,
    RegistrationDate DATE NOT NULL
);

CREATE TABLE Sellers (
    Id INT IDENTITY PRIMARY KEY,
    FirstName NVARCHAR(100) NOT NULL,
    LastName NVARCHAR(100) NOT NULL
);

CREATE TABLE Sales (
    Id INT IDENTITY PRIMARY KEY,
    ProductId INT NOT NULL FOREIGN KEY REFERENCES Products(Id),
    CustomerId INT NOT NULL FOREIGN KEY REFERENCES Customers(Id),
    SellerId INT NOT NULL FOREIGN KEY REFERENCES Sellers(Id),
    Quantity INT NOT NULL CHECK (Quantity > 0),
    SaleDate DATE NOT NULL,
    TotalAmount MONEY NOT NULL CHECK (TotalAmount > 0)
);

INSERT INTO Manufacturers (Name) VALUES
('Nike'),
('Adidas'),
('Puma'),
('Reebok'),
('Under Armour');

INSERT INTO Categories (Name) VALUES
('Shoes'),
('Clothes'),
('Accessories'),
('Sport equipment');

INSERT INTO Products (Name, CategoryId, ManufacturerId, Price, Quantity) VALUES
('Air Zoom',1,1,4500,10),
('Ultraboost',1,2,5000,5),
('Running T-shirt',2,1,1200,20),
('Football Ball',4,3,1500,15),
('Training Shorts',2,2,1000,0),
('Backpack Sport',3,4,2000,7),
('Gym Gloves',3,5,800,25),
('Sneakers Classic',1,3,3500,3);

INSERT INTO Customers (FirstName, LastName, RegistrationDate) VALUES
('Ivan','Petrenko','2022-01-10'),
('Oleh','Shevchenko','2023-05-12'),
('Anna','Koval','2021-03-15'),
('Maria','Tkachenko','2024-02-01'),
('Dmytro','Bondarenko','2020-06-20'),
('Olena','Melnyk','2023-11-05');

INSERT INTO Sellers (FirstName, LastName) VALUES
('Serhii','Koval'),
('Andrii','Boyko'),
('Olha','Romanenko');

INSERT INTO Sales (ProductId, CustomerId, SellerId, Quantity, SaleDate, TotalAmount) VALUES
(1,1,1,1,'2024-01-01',4500),
(2,2,2,1,'2024-01-05',5000),
(3,3,1,2,'2024-01-10',2400),
(4,4,3,1,'2024-01-12',1500),
(1,5,1,1,'2024-02-01',4500),
(8,1,2,1,'2024-02-05',3500),
(7,6,3,3,'2024-02-10',2400);

EXEC GetAllProducts
EXEC GetProductsByCategory 'Shoes'
EXEC GetTop3OldestCustomers
EXEC GetBestSeller
EXEC CheckManufacturerProducts 'Nike'
EXEC GetMostPopularManufacturer
EXEC DeleteCustomersAfterDate '2023-01-01'