--Question 1

--Create product table
CREATE TABLE Product(
    ProductID INT AUTO_INCREMENT,
    ProductName VARCHAR NOT NULL
);

--Insert data

INSERT INTO Product (ProductID, ) VALUES
('Laptop')
('Mouse')
('Tablet')
('Keyboard')

--ProductDetail table
CREATE TABLE ProductDetail(
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100)
    ProductID INT
    FOREIGN KEY (ProductID) REFERENCES Product (ProductID)
);

INSERT INTO ProductDetail (OrderID, CustomerName, Product) VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse'),
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse'),
(103, 'Emily Clark', 'Phone');


--Question2

CREATE TABLE Orders AS
SELECT DISTINCT 
    OrderID,
    CustomerName
FROM OrderDetails;

--Proceeding to create orderitems fully dependent on whole key

CREATE TABLE OrderItems AS
SELECT 
    OrderID,
    Product,
    Quantity
FROM OrderDetails;

